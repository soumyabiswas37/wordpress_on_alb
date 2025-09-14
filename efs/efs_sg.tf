resource "aws_security_group" "efs_sg" {
    name = "EFS-SG"
    description = "To allow the connectivity between the instances and EFS"
    vpc_id = var.vpc_id
    tags = {
      Name = "EFS-SG"
    }
}

resource "aws_security_group_rule" "allow_nfs_from_asg" {
      type = "ingress"
      from_port = var.nfs_port
      to_port = var.nfs_port
      protocol = "tcp"
      security_group_id = aws_security_group.efs_sg.id
      source_security_group_id = var.asg_sg
      description = "Allow NFS traffic from ASG instances"
}

resource "aws_security_group_rule" "allow_nfs_from_ec2" {
      type = "ingress"
      from_port = var.nfs_port
      to_port = var.nfs_port
      protocol = "tcp"
      security_group_id = aws_security_group.efs_sg.id
      source_security_group_id = var.ec2_sg
      description = "Allow NFS traffic from ASG instances"
}

# resource "aws_vpc_security_group_ingress_rule" "efs_ingress1" {
#     security_group_id = aws_security_group.efs_sg.id
#     cidr_ipv4 = var.outbound_cidr
#     from_port = var.nfs_port
#     to_port = var.nfs_port
#     ip_protocol = "tcp"
# }

resource "aws_vpc_security_group_egress_rule" "efs_egress1" {
    security_group_id = aws_security_group.efs_sg.id
    cidr_ipv4 = var.outbound_cidr
    ip_protocol = "-1"
}