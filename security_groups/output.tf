output "Autoscaling_Security_Group_ID" {
    value = aws_security_group.asg_security_group.id
}

output "Test_Instance_Security_Group" {
    value = aws_security_group.test_sg.id
}

output "ALB_Security_Group_ID" {
    value = aws_security_group.alb_sg.id
}