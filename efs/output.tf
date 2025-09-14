output "EFS_DNS_NAME" {
    value = aws_efs_file_system.new_efs.dns_name
}

output "EFS_ID" {
    value = aws_efs_file_system.new_efs.id
}

output "EFS_MOUNT_TARGET_SUBNET_ID" {
    value = [ for i in data.aws_efs_mount_target.new_target_id: i.subnet_id ]
}

output "MOUNT_TARGET_IPV4_ADDRESS" {
    value = [ for j in data.aws_efs_mount_target.new_target_id: j.ip_address ]
}