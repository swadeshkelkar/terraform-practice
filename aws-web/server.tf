data "aws_ami" "al2023" {
  most_recent = true
  owners = [ "amazon" ]

  filter {
    name = "name"
    values = [ "al2023-ami-2023.*-x86_64" ]
  }
}

resource "aws_instance" "web" {
  ami = data.aws_ami.al2023.id
  instance_type = "t3.micro"
  subnet_id = aws_subnet.public.id
   vpc_security_group_ids = [ aws_security_group.web.id ]

   user_data = <<-EOF
    #!/bin/bash
    dnf install -y nginx
    systemctl enable --now nginx
  EOF

  depends_on = [ 
    aws_route_table_association.public,
    aws_vpc_security_group_egress_rule.all
   ]
}

output "url" {
  value = "http://${aws_instance.web.public_ip}"
}