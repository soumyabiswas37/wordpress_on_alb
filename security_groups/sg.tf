resource "aws_security_group" "asg_security_group" {
    name = "ASG-${terraform.workspace}"
    vpc_id = var.vpc_id
    description = "To allow inbound and outbound rules to ASG"
    tags = {
      Name = "ASG-${terraform.workspace}"
    }
}

# resource "aws_vpc_security_group_ingress_rule" "ingress1" {
#     security_group_id = aws_security_group.asg_security_group.id
#     cidr_ipv4 = var.inbound_cidr
#     from_port = var.from_port1
#     to_port = var.from_port1
#     ip_protocol = "tcp"
# }

resource "aws_security_group_rule" "allow_http_from_alb" {
    type = "ingress"
    from_port = var.from_port1
    to_port = var.from_port1
    protocol = "tcp"
    security_group_id = aws_security_group.asg_security_group.id
    source_security_group_id = aws_security_group.alb_sg.id
    description = "Allow NFS traffic from ASG instances"
}

resource "aws_vpc_security_group_ingress_rule" "ingress2" {
    security_group_id = aws_security_group.asg_security_group.id
    cidr_ipv4 = var.inbound_cidr
    from_port = var.from_port2
    to_port = var.from_port2
    ip_protocol = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "egress1" {
    security_group_id = aws_security_group.asg_security_group.id
    cidr_ipv4 = var.outbound_cidr
    ip_protocol = "-1"
}