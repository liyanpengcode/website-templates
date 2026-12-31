variable "project_id" {
  description = "GCP项目ID"
}

variable "project_name" {
  default = "webtemplate"
}

variable "region" {
  default = "asia-east1"   # 台湾，国内访问快；也可选 asia-northeast1(东京)
}

variable "environment" {
  default = "prod"
}

variable "domain_name" {
  description = "你的域名，如 example.com"
}

variable "db_tier" {
  default = "db-n1-standard-1"   # 1vCPU/3.75GB，约$25/月；测试用 db-f1-micro
}
