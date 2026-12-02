aws_region            = "ap-south-1"
env                   = "dev"

vpc_cidr              = "10.0.0.0/16"
public_subnet_cidrs   = ["10.0.1.0/24"]
private_subnet_cidrs  = ["10.0.2.0/24"]
azs                   = ["ap-south-1a"]

nat_gateway_count     = 1
ssh_ingress_cidr      = "0.0.0.0/0"

instance_type         = "t3.micro"
ami_id                = "ami-083cf4acad89c8905"
key_name              = "multi-cloud-assignment-aws-keypairs"

s3_bucket_name        = "mycompany-dev-bucket2024"
