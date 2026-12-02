variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "ssh_ingress_cidr" {
  description = "CIDR block allowed to SSH into instances (restrict this in prod)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "env" {
  description = "Environment name"
  type        = string
}
