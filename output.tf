output "instance_public_ip" {
  description = "Public IP address of the deployed web server"
  value       = aws_instance.web.public_ip
}

output "instance_id" {
  description = "The internal AWS identifier for the EC2 instance"
  value       = aws_instance.web.id
}

