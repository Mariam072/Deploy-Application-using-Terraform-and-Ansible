resource "aws_key_pair" "main" {
  key_name   = "demo-project-key"
  public_key = file("~/.ssh/myec2_key.pub")
}
#================================================
module "subnet" {
  source     = "./module_subnet"
  vpc_id     = aws_vpc.manual.id
  cidr_block = var.rootsubnetcidr

  tags = merge(local.common_tags, {
    Name = "${local.project_name}-public"
  })
}
#================================================

module "routing" {
  source    = "./module_routing"
  vpc_id    = aws_vpc.manual.id
  subnet_id = module.subnet.subnet_id
}
#================================================
resource "aws_security_group" "web_sg" {
  name   = "${local.project_name}-sg"
  vpc_id = aws_vpc.manual.id

  dynamic "ingress" {
    for_each = local.allowed_ports
    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = local.common_tags
}


#================================================
module "ec2" {
  source = "./module_ec2"

  subnet_ids        = [module.subnet.subnet_id]
  instance_type     = local.instance_type
  instance_count    = local.instance_count
  security_group_id = aws_security_group.web_sg.id
  key_name          = aws_key_pair.main.key_name

  tags = merge(local.common_tags, {
    Name = "${local.project_name}-ec2"
  })
}
#==============================================
resource "null_resource" "ansible" {
  depends_on = [module.ec2]

  provisioner "local-exec" {
    command = <<EOT
ansible-playbook \
  -i '${module.ec2.public_ips[0]},' \
  --user ec2-user \
  --private-key ~/.ssh/myec2_key \
  ./ansible/playbook.yml
EOT
  }
}