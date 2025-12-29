provider "aws" {
  region = var.region
}

module "network" {
  source = "./modules/network"
  vpc_cidr = var.vpc_cidr
  subnet_cidr = var.subnet_cidr
}

module "security" {
  source = "./modules/security"
  vpc_id = module.network.vpc_id
}

module "compute" {
  source = "./modules/compute"
  subnet_id = module.network.subnet_id
  security_group_id = module.security.sg_id
  instance_type = var.instance_type
  instance_count = var.instance_count
  key_name = var.ssh_key_name
}
