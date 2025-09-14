resource "aws_subnet" "public1" {
    vpc_id = var.vpc_id
    cidr_block = var.cidr1
    tags = {
      Name = "Public CIDR 1"
    }
    availability_zone = var.az1
}

resource "aws_subnet" "public2" {
    vpc_id = var.vpc_id
    cidr_block = var.cidr2
    tags = {
      Name = "Public CIDR 2"
    }
    availability_zone = var.az2
}

resource "aws_subnet" "private1" {
    vpc_id = var.vpc_id
    cidr_block = var.private_cidr1
    tags = {
      Name = "Private CIDR 1"
    }
    availability_zone = var.az1
}

resource "aws_subnet" "private2" {
    vpc_id = var.vpc_id
    cidr_block = var.private_cidr2
    tags = {
      Name = "Private CIDR 2"
    }
    availability_zone = var.az2
}