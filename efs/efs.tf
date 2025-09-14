resource "aws_efs_file_system" "new_efs" {
    creation_token = "My-New-EFS-Token"
    tags = {
        Name = "EFS-For-Web-Server"
    }
    protection {
      replication_overwrite = "ENABLED"
    }
}

resource "aws_efs_mount_target" "new_target" {
    count = length(var.subnet)
    file_system_id = aws_efs_file_system.new_efs.id
    subnet_id = var.subnet[count.index]
    security_groups = ["${aws_security_group.efs_sg.id}"]
}

data "aws_efs_mount_target" "new_target_id" {
    count = length(var.subnet)
    mount_target_id = aws_efs_mount_target.new_target[count.index].id
}