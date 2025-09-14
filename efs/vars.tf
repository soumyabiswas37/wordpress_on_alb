variable "vpc_id" {}
variable "asg_sg" {}
variable "nfs_port" {}
variable "outbound_cidr" {}
variable "ec2_sg" {}
variable "subnet" {
    type = list(string)
}