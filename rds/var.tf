variable "vpc" {}
variable "public_subnet_cidr1" {}
variable "public_subnet_cidr2" {}
variable "private_subnet_id1" {}
variable "private_subnet_id2" {}
variable "db_storage" {}
variable "db_engine" {}
variable "engine_version" {}
variable "db_instance_class" {}
variable "parameter_group_name" {}
variable "outbound_cidr" {}
variable "dblogin_user_name" {
    type = string
    sensitive = true
}
# variable "dblogin_password" {
#     type = string
#     sensitive = true
# }