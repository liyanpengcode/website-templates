output "ecr_repository_url" {
  value       = aws_ecr_repository.app.repository_url
  description = "Docker镜像推送地址"
}

output "alb_dns_name" {
  value       = aws_lb.main.dns_name
  description = "负载均衡器地址"
}

output "cloudfront_domain" {
  value       = aws_cloudfront_distribution.main.domain_name
  description = "CDN地址"
}

output "rds_endpoint" {
  value       = aws_db_instance.mysql.endpoint
  description = "数据库连接地址"
  sensitive   = true
}

output "route53_nameservers" {
  value       = aws_route53_zone.main.name_servers
  description = "域名NS记录（填到域名注册商）"
}

output "frontend_bucket" {
  value       = aws_s3_bucket.frontend.bucket
  description = "前端文件上传到此S3 Bucket"
}

output "monthly_cost_estimate" {
  value = {
    ECS_Fargate  = "~$15/月 (0.5vCPU/1GB x2)"
    RDS_MySQL    = "~$15/月 (db.t3.micro)"
    ALB          = "~$16/月"
    CloudFront   = "~$1/月 (前100GB免费)"
    NAT_Gateway  = "~$32/月"
    Total        = "~$79/月起"
  }
}
