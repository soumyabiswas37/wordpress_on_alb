resource "aws_security_group" "alb_sg" {
    name = "alb-sg"
    description = "Sg for load balancer"
    vpc_id = var.vpc_id
    tags = {
        Name = "ALB-WebServer-SG"
    }
}

resource "aws_vpc_security_group_ingress_rule" "ingress_rule1" {
    cidr_ipv4 = var.alb_cidr
    from_port = var.alb_from_port1
    to_port = var.alb_from_port1
    ip_protocol = "tcp"
    security_group_id = aws_security_group.alb_sg.id
}

resource "aws_vpc_security_group_ingress_rule" "ingress_rule2" {
    cidr_ipv4 = var.alb_cidr
    from_port = var.alb_from_port2
    to_port = var.alb_from_port2
    ip_protocol = "tcp"
    security_group_id = aws_security_group.alb_sg.id
}

resource "aws_vpc_security_group_egress_rule" "egress_rule1" {
    cidr_ipv4 = var.alb_cidr
    ip_protocol = -1
    security_group_id = aws_security_group.alb_sg.id
}