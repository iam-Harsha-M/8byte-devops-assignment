resource "aws_db_subnet_group" "main" { name = "${var.project_name}-${var.environment}-db-subnets"; subnet_ids = var.subnet_ids }
resource "aws_security_group" "rds" { name = "${var.project_name}-${var.environment}-rds"; vpc_id = var.vpc_id }
resource "aws_vpc_security_group_ingress_rule" "postgres" { security_group_id = aws_security_group.rds.id; cidr_ipv4 = "10.0.0.0/8"; from_port = 5432; to_port = 5432; ip_protocol = "tcp" }
resource "aws_db_instance" "main" {
  identifier = "${var.project_name}-${var.environment}-postgres"
  engine = "postgres"
  engine_version = "16"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  db_name = "appdb"
  username = var.db_username
  password = var.db_password
  db_subnet_group_name = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.rds.id]
  skip_final_snapshot = true
  backup_retention_period = 7
  publicly_accessible = false
}
