variable "project_name" {
  default = "webtemplate"
}

variable "aws_region" {
  default = "ap-east-1"   # 香港，国内访问快
}

variable "environment" {
  default = "prod"
}

variable "domain_name" {
  description = "你的域名，如 example.com"
}

variable "db_instance_class" {
  default = "db.t3.micro"   # 免费套餐，生产用 db.t3.small
}

variable "task_cpu" {
  default = 512    # 0.5 vCPU
}

variable "task_memory" {
  default = 1024   # 1 GB
}

variable "app_count" {
  default = 2      # 最少2个容器保证高可用
}
