output "PUBLIC_ROUTE_TABLE_ID" {
    value = aws_route_table.web_rt.id
}

output "PRIVATE_ROUTE_TABLE_ID1" {
    value = aws_route_table.private_route_table1.id
}

output "PRIVATE_ROUTE_TABLE_ID2" {
    value = aws_route_table.private_route_table2.id
}