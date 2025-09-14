variable "vpc_cidr_block" {}
variable "cidr1" {}
variable "cidr2" {}
variable "destination_cidr1" {}
variable "destination_cidr2" {}
variable "private_cidr1" {}
variable "private_cidr2" {}
variable "az1" {}
variable "az2" {}
variable "route_cidr" {}
variable "alb_cidr" {}
variable "alb_from_port1" {}
variable "alb_from_port2" {}

variable "nfs_port" {}

variable "image_id" {}
variable "instance_type" {}
variable "key_name" {}
variable "from_port1" {}
variable "from_port2" {}
variable "outbound_cidr" {}
variable "asg_az1" {}
variable "asg_az2" {}
variable "sns_endpoint" {
    type = list(string)
}

variable "db_instance_class" {}
variable "db_storage" {}
variable "parameter_group_name" {}
variable "db_engine" {}
variable "engine_version" {}
variable "dblogin_user_name" {
    type = string
    sensitive = true
}

# variable "dblogin_password" {
#     type = string
#     sensitive = true
# }