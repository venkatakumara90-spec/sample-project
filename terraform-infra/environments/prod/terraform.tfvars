aws_region            = "ap-south-1"
env                   = "prod"

vpc_cidr              = "10.2.0.0/16"
public_subnet_cidrs   = ["10.2.1.0/24", "10.2.2.0/24", "10.2.3.0/24"]
private_subnet_cidrs  = ["10.2.11.0/24", "10.2.12.0/24", "10.2.13.0/24"]
azs                   = ["ap-south-1a", "ap-south-1b", "ap-south-1c"]

# One NAT Gateway per AZ for high availability (more cost than dev/test's shared NAT).
nat_gateway_count     = 3

# Restrict this to your VPN/bastion or office CIDR in real prod - never leave it open.
ssh_ingress_cidr      = "203.0.113.0/24"

instance_type         = "t3.micro"
ami_id                = "ami-083cf4acad89c8905"
key_name              = "multi-cloud-assignment-aws-keypairs"

s3_bucket_name        = "mycompany-prod-bucket2026"
