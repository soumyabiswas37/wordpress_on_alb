resource "aws_security_group" "db_sg" {
    name = "db_sg"
    description = "Security Group for RDS"
    vpc_id = var.vpc
    tags = {
      Name = "DB-SG"
    }
}

resource "aws_vpc_security_group_ingress_rule" "db_ingress1" {
    security_group_id = aws_security_group.db_sg.id
    ip_protocol = "tcp"
    from_port = "3306"
    to_port = "3306"
    cidr_ipv4 = var.public_subnet_cidr1
}

resource "aws_vpc_security_group_ingress_rule" "db_ingress2" {
    security_group_id = aws_security_group.db_sg.id
    ip_protocol = "tcp"
    from_port = "3306"
    to_port = "3306"
    cidr_ipv4 = var.public_subnet_cidr2
}

resource "aws_vpc_security_group_egress_rule" "db_egress1" {
    security_group_id = aws_security_group.db_sg.id
    cidr_ipv4 = var.outbound_cidr
    ip_protocol = "-1"
}