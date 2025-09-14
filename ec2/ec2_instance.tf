resource "aws_instance" "test_instance" {
    ami = var.ami_id
    key_name = var.key_name
    instance_type = var.instance_type
    associate_public_ip_address = true
    availability_zone = var.az1
    root_block_device {
        delete_on_termination = true
        volume_type = "gp3"
        volume_size = "12"
    }
    vpc_security_group_ids = [ "${var.test_sg_id}" ]
    tags = {
        Name = "TEST-Instance"
    }
    subnet_id = var.subnet1
}

resource "null_resource" "package_install" {
    provisioner "remote-exec" {
        inline = [
            "sudo yum update -y",
            "sudo yum install httpd -y",
            "sudo yum install git -y",
            "sudo yum install mariadb105 php8.2 -y",
            "sudo yum install php-mysqli -y",
            "sudo yum install telnet -y",
            "sudo yum install amazon-efs-utils -y",
            "sudo mount -t nfs4 -o nfsvers=4.1 ${var.efs_dns}:/ /var/www/html",
            "echo '${var.efs_dns}:/ /var/www/html nfs4 defaults,_netdev 0 0' | sudo tee -a /etc/fstab > /dev/null",
        ]
        connection {
            type = "ssh"
            user = "ec2-user"
            private_key = file("${path.module}/new_key_1.pem")
            host = aws_instance.test_instance.public_ip
        }
    }
    depends_on = [ aws_instance.test_instance ]
}

resource "null_resource" "webapp_configure" {
    provisioner "remote-exec" {
        inline = [
            "sudo git clone https://github.com/WordPress/WordPress.git",
            "sudo mv WordPress/* /var/www/html/",
            "sudo chown apache /var/www/html -R",
            "sudo echo '<?php http_response_code(200); echo \"OK\";' | sudo tee /var/www/html/health",
            "sudo systemctl enable --now httpd"
        ]
        connection {
            type = "ssh"
            user = "ec2-user"
            private_key = file("${path.module}/new_key_1.pem")
            host = aws_instance.test_instance.public_ip
        }
    }
    depends_on = [ null_resource.package_install ]
}

resource "aws_ami_from_instance" "new_ami" {
    name = "ami_for_web_server"
    source_instance_id = aws_instance.test_instance.id
    depends_on = [ null_resource.webapp_configure, null_resource.package_install ]
}