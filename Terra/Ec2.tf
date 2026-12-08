resource "aws_key_pair" "deployer" {
  key_name   = "terraformkey"
  public_key = file("terraformkey.pub")
}

resource "aws_default_vpc" "default" {
}
resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_default_vpc.default.id
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_instance" "example"{
  for_each = var.instances 
  ami = each.value.ami
  instance_type = each.value.instance_type
  #count = 3
  #ami           = "ami-0c30b7300f5fb34cd"
  #instance_type = "t2.micro"
  key_name = aws_key_pair.deployer.key_name
  vpc_security_group_ids = [aws_security_group.allow_tls.id]
  root_block_device {
    volume_size = 10
    volume_type = "gp3"
  }
  tags = {
    #Name = "HelloWorld"
    Name = each.key
    OS_Family = each.value.os_family
  }


}

resource "aws_ec2_instance_state" "manage_state" {
  for_each = aws_instance.example

  instance_id = each.value.id
  state       = var.instance_state
}