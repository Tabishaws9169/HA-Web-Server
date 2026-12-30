module "vpc" {
  source      = "./modules/vpc"
  vpc_cidr    = var.vpc_cidr
  subnet_cidr = var.subnet_cidr
}
module "sg" {
  source = "./modules/sg"
  vpc_id = module.vpc.vpc_id # module.vpc is the source path where
  # this variable vpc_id is coming from
}
module "ec2" {
  source    = "./modules/ec2"
  sg_id     = module.sg.ec2_sg_id
  subnet_id = module.vpc.subnet_id
}

module "alb" {  # the following variables are being used in module alb
  source       = "./modules/alb"
  sg_id        = module.sg.alb_sg_id
  subnets      = module.vpc.subnet_id
  vpc_id       = module.vpc.vpc_id
  ec2-instance = module.ec2.ec2-instance
}
module "route53" {
  source       = "./modules/route53"
  alb_dns_name = module.alb.alb_dns_name
}
 