output "adminer_url" {
    description = "Open this url to access adminer"
  value = "http://localhost:${var.adminer_port}"
}

output "db_host" {
  value = docker_container.db.name
}