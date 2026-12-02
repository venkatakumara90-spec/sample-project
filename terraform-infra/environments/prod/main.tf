terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source   = "../../modules/vpc"
  vpc_cidr = var.vpc_cidr
  env      = var.env
}

module "igw" {
  source = "../../modules/igw"
  vpc_id = module.vpc.vpc_id
  env    = var.env
}

module "subnets" {
  source                = "../../modules/subnets"
  vpc_id                = module.vpc.vpc_id
  public_subnet_cidrs   = var.public_subnet_cidrs
  private_subnet_cidrs  = var.private_subnet_cidrs
  azs                   = var.azs
  env                   = var.env
}

module "nat_gateway" {
  source            = "../../modules/nat-gateway"
  public_subnet_ids = module.subnets.public_subnet_ids
  nat_gateway_count = var.nat_gateway_count
  env               = var.env
}

module "route_tables" {
  source              = "../../modules/route-tables"
  vpc_id              = module.vpc.vpc_id
  igw_id              = module.igw.igw_id
  nat_gateway_ids     = module.nat_gateway.nat_gateway_ids
  public_subnet_ids   = module.subnets.public_subnet_ids
  private_subnet_ids  = module.subnets.private_subnet_ids
  env                 = var.env
}

module "nacl" {
  source              = "../../modules/nacl"
  vpc_id              = module.vpc.vpc_id
  vpc_cidr            = var.vpc_cidr
  public_subnet_ids   = module.subnets.public_subnet_ids
  private_subnet_ids  = module.subnets.private_subnet_ids
  env                 = var.env
}

module "security_groups" {
  source           = "../../modules/security-groups"
  vpc_id           = module.vpc.vpc_id
  ssh_ingress_cidr = var.ssh_ingress_cidr
  env              = var.env
}

module "ec2" {
  source             = "../../modules/ec2"
  ami_id             = var.ami_id
  instance_type      = var.instance_type
  subnet_id          = module.subnets.public_subnet_ids[0]
  security_group_id  = module.security_groups.web_sg_id
  key_name           = var.key_name
  env                = var.env
}

module "s3" {
  source      = "../../modules/s3"
  bucket_name = var.s3_bucket_name
  env         = var.env
}
