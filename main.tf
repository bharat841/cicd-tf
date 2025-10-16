module "vpc" {
  source = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
}

module "web" {
  source = "./modules/web"
  subnet_id        = module.vpc.public_subnet_id
  security_group_id = module.vpc.security_group_id
  key_name         = var.key_name
}
