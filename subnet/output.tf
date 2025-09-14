output "Public_SUBNET1" {
    value = aws_subnet.public1.id
}

output "Public_SUBNET2" {
    value = aws_subnet.public2.id
}

output "Private_SUBNET1" {
    value = aws_subnet.private1.id
}

output "Private_SUBNET2" {
    value = aws_subnet.private2.id
}