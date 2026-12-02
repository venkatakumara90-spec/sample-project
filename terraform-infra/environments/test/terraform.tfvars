aws_region            = "ap-south-1"
env                   = "test"

vpc_cidr              = "10.1.0.0/16"
public_subnet_cidrs   = ["10.1.1.0/24", "10.1.2.0/24"]
private_subnet_cidrs  = ["10.1.3.0/24", "10.1.4.0/24"]
azs                   = ["ap-south-1a", "ap-south-1b"]

nat_gateway_count     = 1
ssh_ingress_cidr      = "0.0.0.0/0"

instance_type         = "t3.small"
ami_id                = "ami-083cf4acad89c8905"
key_name              = "multi-cloud-assignment-aws-keypairs"

s3_bucket_name        = "mycompany-dev-bucket2025"
