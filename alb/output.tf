output "target_group_arn" {
    value = aws_lb_target_group.target1.arn
}

output "Load_balancer_DNS_Name" {
    value = aws_lb.webserver_lb.dns_name
}