resource "aws_internet_gateway" "new_gateway" {
    vpc_id = var.vpc_id
    tags = {
      Name = "Internet Gateway for VPC"
    }
}