resource "aws_db_subnet_group" "db_subnet_group1" {
    name = "db_subnet_group1"
    subnet_ids = [var.private_subnet_id1, var.private_subnet_id2]
    tags = {
        Name = "db_subnet_group1"
    }
}

resource "random_password" "rds_master_password" {
  length = 16
  special = true
  override_special = "_!%^"
  min_upper = 1
  min_lower = 1
  min_numeric = 1
  min_special = 1
}

resource "aws_secretsmanager_secret" "rds_master_secret" {
  name = "rds-master-password2" 
  description = "RDS master password for my-rds-instance"
}

resource "aws_secretsmanager_secret_version" "rds_master_secret_version" {
  secret_id = aws_secretsmanager_secret.rds_master_secret.id
  secret_string = random_password.rds_master_password.result
}

resource "aws_db_instance" "rds_for_wordpress" {
    allocated_storage = var.db_storage
    db_name = "wordpress_db"
    engine = var.db_engine
    engine_version = var.engine_version
    instance_class = var.db_instance_class
    parameter_group_name = var.parameter_group_name
    db_subnet_group_name = "${aws_db_subnet_group.db_subnet_group1.id}"
    vpc_security_group_ids = ["${aws_security_group.db_sg.id}"]
    identifier = "${terraform.workspace}-db-instance"
    username = "${var.dblogin_user_name}"
    password = aws_secretsmanager_secret_version.rds_master_secret_version.secret_string
    skip_final_snapshot = true
}