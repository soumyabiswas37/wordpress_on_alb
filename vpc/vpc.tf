resource "aws_vpc" "web_vpc" {
    cidr_block = var.vpc_cidr_block
    enable_dns_hostnames = true
    enable_dns_support = true
    tags = {
        Name = "VPC-FOR-WEB_APPLICATION"
    }
}