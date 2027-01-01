#!/bin/bash
# ============================================================
# 云平台一键初始化脚本
# 用法: bash cloud-init.sh [aws|gcp]
# ============================================================
set -e

CLOUD=${1:-gcp}
GREEN='\033[0;32m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'
info() { echo -e "${GREEN}[✓]${NC} $1"; }
warn() { echo -e "${YELLOW}[!]${NC} $1"; }
err()  { echo -e "${RED}[✗]${NC} $1"; exit 1; }

echo "================================================"
echo "  部署平台: ${CLOUD^^}"
echo "================================================"

# ── 检查依赖工具 ─────────────────────────────────────────────
check_deps() {
  local deps=("terraform" "docker" "git")
  [ "$CLOUD" = "aws" ] && deps+=("aws")
  [ "$CLOUD" = "gcp" ] && deps+=("gcloud")

  for cmd in "${deps[@]}"; do
    command -v $cmd &>/dev/null || err "缺少工具: $cmd，请先安装"
  done
  info "依赖检查通过"
}

# ── AWS 初始化 ────────────────────────────────────────────────
init_aws() {
  info "初始化 AWS..."

  # 读取配置
  read -p "AWS Region [ap-east-1]: " REGION; REGION=${REGION:-ap-east-1}
  read -p "项目名称 [webtemplate]: " PROJECT; PROJECT=${PROJECT:-webtemplate}
  read -p "你的域名: " DOMAIN

  # 创建 Terraform 状态 S3 Bucket
  info "创建 Terraform 状态存储..."
  aws s3 mb s3://${PROJECT}-terraform-state --region $REGION 2>/dev/null || true
  aws s3api put-bucket-versioning \
    --bucket ${PROJECT}-terraform-state \
    --versioning-configuration Status=Enabled

  # 配置 GitHub OIDC（免密部署）
  info "配置 GitHub OIDC..."
  ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
  GITHUB_ORG=$(git remote get-url origin | sed 's/.*github.com[:/]//' | cut -d'/' -f1)
  GITHUB_REPO=$(git remote get-url origin | sed 's/.*github.com[:/]//' | cut -d'/' -f2 | sed 's/.git//')

  # 创建 OIDC Provider
  aws iam create-openid-connect-provider \
    --url https://token.actions.githubusercontent.com \
    --client-id-list sts.amazonaws.com \
    --thumbprint-list 6938fd4d98bab03faadb97b34396831e3780aea1 2>/dev/null || true

  # 创建 IAM Role
  TRUST_POLICY=$(cat <<EOF
{
  "Version": "2012-10-17",
  "Statement": [{
    "Effect": "Allow",
    "Principal": {
      "Federated": "arn:aws:iam::${ACCOUNT_ID}:oidc-provider/token.actions.githubusercontent.com"
    },
    "Action": "sts:AssumeRoleWithWebIdentity",
    "Condition": {
      "StringLike": {
        "token.actions.githubusercontent.com:sub": "repo:${GITHUB_ORG}/${GITHUB_REPO}:*"
      }
    }
  }]
}
EOF
)
  ROLE_ARN=$(aws iam create-role \
    --role-name ${PROJECT}-github-actions \
    --assume-role-policy-document "$TRUST_POLICY" \
    --query Role.Arn --output text 2>/dev/null || \
    aws iam get-role --role-name ${PROJECT}-github-actions --query Role.Arn --output text)

  aws iam attach-role-policy --role-name ${PROJECT}-github-actions \
    --policy-arn arn:aws:iam::aws:policy/AdministratorAccess 2>/dev/null || true

  # Terraform 部署基础设施
  info "运行 Terraform..."
  cd infra/aws
  terraform init -backend-config="bucket=${PROJECT}-terraform-state" \
                 -backend-config="region=$REGION"
  terraform apply -auto-approve \
    -var="project_name=$PROJECT" \
    -var="aws_region=$REGION" \
    -var="domain_name=$DOMAIN"

  # 输出 GitHub Secrets 配置
  echo ""
  warn "请在 GitHub → Settings → Secrets 添加以下值:"
  echo "  AWS_ROLE_ARN = $ROLE_ARN"
  echo "  AWS_REGION   = $REGION"
  echo "  ECS_CLUSTER  = $(terraform output -raw ecs_cluster_name 2>/dev/null || echo '见Terraform输出')"
  echo "  ECS_SERVICE  = $(terraform output -raw ecs_service_name 2>/dev/null || echo '见Terraform输出')"
  echo "  CLOUD_PROVIDER = aws"
}

# ── GCP 初始化 ────────────────────────────────────────────────
init_gcp() {
  info "初始化 GCP..."

  read -p "GCP Project ID: " PROJECT_ID
  read -p "Region [asia-east1]: " REGION; REGION=${REGION:-asia-east1}
  read -p "项目名称 [webtemplate]: " PROJECT; PROJECT=${PROJECT:-webtemplate}
  read -p "你的域名: " DOMAIN

  GITHUB_ORG=$(git remote get-url origin | sed 's/.*github.com[:/]//' | cut -d'/' -f1)
  GITHUB_REPO=$(git remote get-url origin | sed 's/.*github.com[:/]//' | cut -d'/' -f2 | sed 's/.git//')

  gcloud config set project $PROJECT_ID

  # 创建 Terraform 状态 GCS Bucket
  info "创建 Terraform 状态存储..."
  gsutil mb -p $PROJECT_ID -l $REGION gs://${PROJECT}-terraform-state 2>/dev/null || true
  gsutil versioning set on gs://${PROJECT}-terraform-state

  # 创建 GitHub Actions Service Account + Workload Identity
  info "配置 Workload Identity Federation（免密部署）..."
  SA_NAME="${PROJECT}-github"
  gcloud iam service-accounts create $SA_NAME \
    --display-name="GitHub Actions" 2>/dev/null || true
  SA_EMAIL="${SA_NAME}@${PROJECT_ID}.iam.gserviceaccount.com"

  # 赋予必要权限
  for ROLE in roles/run.admin roles/storage.admin roles/artifactregistry.admin \
              roles/cloudsql.admin roles/secretmanager.admin roles/iam.serviceAccountUser; do
    gcloud projects add-iam-policy-binding $PROJECT_ID \
      --member="serviceAccount:$SA_EMAIL" --role="$ROLE" --quiet
  done

  # Workload Identity Pool
  gcloud iam workload-identity-pools create "github-pool" \
    --location="global" --display-name="GitHub" 2>/dev/null || true
  POOL_ID=$(gcloud iam workload-identity-pools describe github-pool \
    --location=global --format="value(name)")

  gcloud iam workload-identity-pools providers create-oidc "github-provider" \
    --location="global" \
    --workload-identity-pool="github-pool" \
    --issuer-uri="https://token.actions.githubusercontent.com" \
    --attribute-mapping="google.subject=assertion.sub,attribute.repository=assertion.repository" \
    --attribute-condition="assertion.repository=='${GITHUB_ORG}/${GITHUB_REPO}'" 2>/dev/null || true

  PROVIDER_ID=$(gcloud iam workload-identity-pools providers describe github-provider \
    --location=global --workload-identity-pool=github-pool --format="value(name)")

  gcloud iam service-accounts add-iam-policy-binding $SA_EMAIL \
    --role="roles/iam.workloadIdentityUser" \
    --member="principalSet://iam.googleapis.com/${POOL_ID}/attribute.repository/${GITHUB_ORG}/${GITHUB_REPO}"

  # Terraform 部署
  info "运行 Terraform..."
  cd infra/gcp
  terraform init -backend-config="bucket=${PROJECT}-terraform-state"
  terraform apply -auto-approve \
    -var="project_id=$PROJECT_ID" \
    -var="project_name=$PROJECT" \
    -var="region=$REGION" \
    -var="domain_name=$DOMAIN"

  LB_IP=$(terraform output -raw load_balancer_ip)

  echo ""
  info "基础设施创建完成！"
  warn "请在 GitHub → Settings → Secrets 添加以下值:"
  echo "  GCP_WORKLOAD_IDENTITY_PROVIDER = $PROVIDER_ID"
  echo "  GCP_SERVICE_ACCOUNT            = $SA_EMAIL"
  echo "  GCP_PROJECT_ID                 = $PROJECT_ID"
  echo "  GCP_REGION                     = $REGION"
  echo "  GCP_SERVICE                    = $PROJECT"
  echo "  GCP_REPO                       = $PROJECT"
  echo "  CLOUD_PROVIDER                 = gcp"
  echo ""
  warn "请将域名 $DOMAIN 的 A 记录指向: $LB_IP"
  info "配置完成后，push代码到main分支即可自动部署！"
}

# ── 入口 ──────────────────────────────────────────────────────
check_deps

case $CLOUD in
  aws) init_aws ;;
  gcp) init_gcp ;;
  *)   err "不支持的平台: $CLOUD，请使用 aws 或 gcp" ;;
esac

info "🎉 初始化完成！下次只需 git push origin main 即可自动部署"
