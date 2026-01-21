variable "subnet_ids" { type = list(string) }
variable "instance_type" { type = string }
variable "instance_count" { type = number }
variable "security_group_id" { type = string }
variable "key_name" { type = string }
variable "tags" { type = map(string) }
