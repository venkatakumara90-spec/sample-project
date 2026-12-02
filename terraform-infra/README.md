# terraform-infra

Production-style Terraform layout: reusable modules + per-environment root
configs, each with its own isolated state.

## Structure

- `modules/` — reusable, environment-agnostic building blocks (vpc, subnets,
  igw, nat-gateway, route-tables, security-groups, nacl, ec2, s3). No
  hardcoded values; everything comes in via variables.
- `environments/dev|test|prod/` — thin root configs that call the modules
  with environment-specific values (`terraform.tfvars`) and their own
  `backend.tf` so each environment has a fully isolated state file.
- `global/s3-backend-bootstrap/` — one-time setup that creates the S3 bucket
  and DynamoDB table used by every environment's `backend.tf`.

## First-time setup

1. Bootstrap the shared backend (state bucket + lock table):

   ```
   cd global/s3-backend-bootstrap
   terraform init
   terraform apply
   ```

2. For each environment, edit `terraform.tfvars` (AMI ID, key pair name,
   bucket name — bucket names must be globally unique) then:

   ```
   cd environments/dev
   terraform init
   terraform plan  -var-file="terraform.tfvars"
   terraform apply -var-file="terraform.tfvars"
   ```

   Repeat for `test/` and `prod/`.

## Notes

- `prod` uses one NAT Gateway per AZ for high availability; `dev`/`test` use
  a single shared NAT Gateway to save cost.
- `ssh_ingress_cidr` in `prod/terraform.tfvars` should be locked down to your
  VPN/bastion/office CIDR — don't leave it as `0.0.0.0/0` in real use.
- Don't commit real AMI IDs, key names, or account-specific values if this
  repo is public; consider `.tfvars` per-user overrides or a secrets manager
  for anything sensitive.
- Each environment's state is fully isolated (`dev/`, `test/`, `prod/` keys
  in the same S3 bucket), so an apply in one environment can never affect
  another's state.
