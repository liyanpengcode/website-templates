output "cloud_run_url" {
  value       = google_cloud_run_v2_service.app.uri
  description = "Cloud Run 服务地址"
}

output "load_balancer_ip" {
  value       = google_compute_global_address.lb_ip.address
  description = "负载均衡IP（配置到域名A记录）"
}

output "artifact_registry_url" {
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/${var.project_name}"
  description = "Docker镜像推送地址"
}

output "cloud_sql_connection" {
  value       = google_sql_database_instance.mysql.connection_name
  description = "Cloud SQL连接名"
  sensitive   = true
}

output "monthly_cost_estimate" {
  value = {
    Cloud_Run    = "~$0-20/月 (按请求计费，有免费额度)"
    Cloud_SQL    = "~$25/月 (db-n1-standard-1)"
    Cloud_CDN    = "~$2/月 (首10GB免费)"
    Load_Balancer = "~$18/月"
    Cloud_Storage = "~$1/月"
    Total        = "~$46/月起，比AWS便宜约40%"
  }
}
