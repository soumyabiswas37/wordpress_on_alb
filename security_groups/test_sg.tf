resource "aws_security_group" "test_sg" {
    name = "Test_SG"
    vpc_id = var.vpc_id
    description = "To allow inbound and outbound rules to ASG"
    tags = {
      Name = "Test_SG"
    }
}

resource "aws_vpc_security_group_ingress_rule" "ec2_ingress1" {
    security_group_id = aws_security_group.test_sg.id
    cidr_ipv4 = var.ec2_inbound_cidr
    from_port = var.ec2_from_port1
    to_port = var.ec2_from_port1
    ip_protocol = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "ec2_ingress2" {
    security_group_id = aws_security_group.test_sg.id
    cidr_ipv4 = var.ec2_inbound_cidr
    from_port = var.ec2_from_port2
    to_port = var.ec2_from_port2
    ip_protocol = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "ec2_egress1" {
    security_group_id = aws_security_group.test_sg.id
    cidr_ipv4 = var.outbound_cidr
    ip_protocol = "-1"
}