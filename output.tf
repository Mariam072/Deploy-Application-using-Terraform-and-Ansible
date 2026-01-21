output "ec2_instance_ids" {
  description = "All EC2 instance IDs from the EC2 module"
  value       = module.ec2.instance_ids
}

output "ec2_public_ips" {
  description = "All EC2 public IPs from the EC2 module"
  value       = module.ec2.public_ips
}

output "ec2_private_ips" {
  description = "All EC2 private IPs from the EC2 module"
  value       = module.ec2.private_ips
}
