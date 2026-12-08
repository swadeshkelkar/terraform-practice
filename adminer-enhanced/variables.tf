variable "postgres_version" {
  description = "Postgres Version to be used"
  type = string
  default = "16"
  validation {
    condition = contains(["15","16","17"], var.postgres_version)
    error_message = "Postgress version must be either of 15, 16 or 17"
  }
}

variable "adminer_port" {
  description = "Port to be used by adminer service externally"
  type = number
  default = 8081
  validation {
    condition = var.adminer_port >= 1024 && var.adminer_port <= 65535
    error_message = "Port must be within 1024 and 65536 both inclusive"
  }
}

variable "db_password" {
    description = "Postgress super password"
  type = string
  sensitive = true
}