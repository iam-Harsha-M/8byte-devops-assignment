variable "aws_region" { type = string }
variable "project_name" { type = string default = "8byte" }
variable "environment" { type = string default = "dev" }
variable "vpc_cidr" { type = string default = "10.0.0.0/16" }
variable "db_username" { type = string default = "appuser" }
variable "db_password" { type = string sensitive = true }
