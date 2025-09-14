resource "aws_route_table" "web_rt" {
    vpc_id = var.vpc_id
    route {
        cidr_block = var.cidr_for_rt
        gateway_id = var.internet_gateway
    }
    tags = {
        Name = "Public Route Table"
    }
}

resource "aws_route_table_association" "association1" {
    subnet_id = var.public1
    route_table_id = aws_route_table.web_rt.id
}

resource "aws_route_table_association" "association2" {
    subnet_id = var.public2
    route_table_id = aws_route_table.web_rt.id
}

resource "aws_route_table" "private_route_table1" {
    vpc_id = var.vpc_id
    tags = {
        Name = "Private_Route1"
    }
}

resource "aws_route_table" "private_route_table2" {
    vpc_id = var.vpc_id
    tags = {
        Name = "Private_Route2"
    }
}

resource "aws_route" "private_route1" {
    route_table_id = aws_route_table.private_route_table1.id
    nat_gateway_id = aws_nat_gateway.nat_gateway1.id
    destination_cidr_block = var.destination_cidr1
}

resource "aws_route" "private_route2" {
    route_table_id = aws_route_table.private_route_table2.id
    nat_gateway_id = aws_nat_gateway.nat_gateway2.id
    destination_cidr_block = var.destination_cidr2
}

resource "aws_route_table_association" "private_association1" {
    subnet_id = "${var.private1}"
    route_table_id = aws_route_table.private_route_table1.id
}

resource "aws_route_table_association" "private_association2" {
    subnet_id = "${var.private2}"
    route_table_id = aws_route_table.private_route_table2.id
}