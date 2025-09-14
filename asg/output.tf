output "Autoscaling_Group_ID" {
    value = aws_autoscaling_group.new_asg.id
}

output "Autoscaling_Group_Name" {
    value = aws_autoscaling_group.new_asg.name
}