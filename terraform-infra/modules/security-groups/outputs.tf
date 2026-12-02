output "web_sg_id" {
  description = "ID of the web/app security group"
  value       = aws_security_group.web.id
}
