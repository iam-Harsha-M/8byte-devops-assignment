variable "project_name" { type = string }
variable "environment" { type = string }
variable "subnet_ids" { type = list(string) }
variable "vpc_id" { type = string }
variable "db_username" { type = string }
variable "db_password" { type = string sensitive = true }
