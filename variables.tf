variable "rootsubnetcidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "config" {
  type = object({
    environment         = string
    region              = string
    project_name        = string
    owner               = string
    instance_type_map   = map(string)
    base_instance_count = map(number)
    allowed_ports_map   = map(list(number))
  })
}
