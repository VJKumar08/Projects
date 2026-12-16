data "aws_availability_zones" "available" {
  state = "available"
}

module "vpc" {
  source = "./modules/vpc"

  name_prefix         = local.name_prefix
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone   = data.aws_availability_zones.available.names[0]
  enable_nat_gateway  = var.enable_nat_gateway
}

module "sg" {
  source = "./modules/sg"

  name_prefix     = local.name_prefix
  vpc_id          = module.vpc.vpc_id
  security_groups = var.security_groups
}

module "ec2" {
  source = "./modules/ec2"

  name_prefix = local.name_prefix
  ami_id      = var.ami_id
  key_name    = var.key_name
  instances   = var.instances
  sg_ids      = module.sg.sg_ids
  subnet_ids = {
    public  = module.vpc.public_subnet_id
    private = module.vpc.private_subnet_id
  }
}