variable "public_subnet_ids" {
  description = "List of public subnet IDs to place NAT Gateway(s) in"
  type        = list(string)
}

variable "nat_gateway_count" {
  description = "Number of NAT Gateways to create (1 for dev/test, one per AZ for prod HA)"
  type        = number
  default     = 1
}

variable "env" {
  description = "Environment name"
  type        = string
}
