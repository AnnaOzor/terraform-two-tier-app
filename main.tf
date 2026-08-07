module "vpc" {
  source = "./modules/vpc"

  project_name = var.project_name
  vpc_cidr     = var.vpc_cidr
}

module "networking" {
  source = "./modules/networking"

  project_name = var.project_name
  vpc_id       = module.vpc.vpc_id

  public_subnet_1_cidr  = var.public_subnet_1_cidr
  public_subnet_2_cidr  = var.public_subnet_2_cidr
  private_subnet_1_cidr = var.private_subnet_1_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr

  availability_zone_1 = var.availability_zone_1
  availability_zone_2 = var.availability_zone_2
}

module "security_groups" {
  source = "./modules/security_groups"

  project_name = var.project_name
  vpc_id       = module.vpc.vpc_id
  my_ip        = var.my_ip
}

module "compute" {
  source = "./modules/compute"

  project_name = var.project_name

  public_subnet_id = module.networking.public_subnet_1_id

  web_security_group_id = module.security_groups.web_security_group_id

  instance_type = var.instance_type
  key_name      = var.key_name
}

module "database" {
  source = "./modules/database"

  project_name = var.project_name

  private_subnet_1_id = module.networking.private_subnet_1_id
  private_subnet_2_id = module.networking.private_subnet_2_id

  database_security_group_id = module.security_groups.database_security_group_id

  db_instance_class = var.db_instance_class
  allocated_storage = var.allocated_storage

  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password
}