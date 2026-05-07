output "vpc_id" {
  description = "The ID of the custom VPC from the network module"
  value       = module.network.vpc_id
}

output "web_server_ip" {
  description = "Publiic IP of the EC2 instance from the compute module"
  value       = module.compute.public_ip
}
