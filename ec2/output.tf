output "AMI_ID" {
  value = aws_ami_from_instance.new_ami.id
}

output "TEST_INSTANCE_ID" {
  value = aws_instance.test_instance.id
}