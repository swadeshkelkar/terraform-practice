variable "my_ip" {
  type = string
  description = "Your IP address with /32 string at the end"
}

resource "aws_security_group" "web" {
  name = "tf-learn-web"
  vpc_id = aws_vpc.main.id
}

resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.web.id
  cidr_ipv4 = var.my_ip
  to_port = 80
  from_port = 80
  ip_protocol = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "all" {
  security_group_id = aws_security_group.web.id
  cidr_ipv4 = "0.0.0.0/0"
  ip_protocol = "-1"
}