output "vpc_id" {
  description = "The ID of the custom VPC"
  value       = aws_vpc.mian.id
}

output "instance_public_ip" {
  description = "Public IP address of the deployed web server"
  value       = aws_instance.web.public_ip
}

output "ssh_connection_string" {
  description = "Command to connect to the instance (requires key setup)"
  value       = "ssh -i <your-key.pem> ec2-user@${aws_instance.web.public_ip}"
}
