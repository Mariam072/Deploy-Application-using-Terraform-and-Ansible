output "instance_ids" {
  description = "EC2 instance IDs"
  value       = aws_instance.this[*].id
}

output "public_ips" {
  description = "EC2 public IPs"
  value       = aws_instance.this[*].public_ip
}

output "private_ips" {
  description = "EC2 private IPs"
  value       = aws_instance.this[*].private_ip
}
