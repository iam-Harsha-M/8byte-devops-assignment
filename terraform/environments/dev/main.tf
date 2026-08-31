data "aws_availability_zones" "available" { state = "available" }

module "network" {
  source = "../../modules/network"
  project_name = var.project_name
  environment = var.environment
  vpc_cidr = var.vpc_cidr
  azs = slice(data.aws_availability_zones.available.names, 0, 2)
}

module "ecr" {
  source = "../../modules/ecr"
  repository_name = "${var.project_name}-app"
}

module "eks" {
  source = "../../modules/eks"
  project_name = var.project_name
  environment = var.environment
  vpc_id = module.network.vpc_id
  private_subnet_ids = module.network.private_subnet_ids
}

module "rds" {
  source = "../../modules/rds"
  project_name = var.project_name
  environment = var.environment
  subnet_ids = module.network.private_subnet_ids
  vpc_id = module.network.vpc_id
  db_username = var.db_username
  db_password = var.db_password
}
