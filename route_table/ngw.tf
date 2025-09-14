resource "aws_eip" "new_eip1" {
    domain = "vpc"
}

resource "aws_nat_gateway" "nat_gateway1" {
    allocation_id = aws_eip.new_eip1.id
    subnet_id = var.private1
    tags = {
      Name = "NAT_GATEWAY_1"
    }
}

resource "aws_eip" "new_eip2" {
    domain = "vpc"
}

resource "aws_nat_gateway" "nat_gateway2" {
    allocation_id = aws_eip.new_eip2.id
    subnet_id = var.private2
    tags = {
      Name = "NAT_GATEWAY_2"
    }
}