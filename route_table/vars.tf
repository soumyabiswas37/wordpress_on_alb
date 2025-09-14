variable "vpc_id" {}
variable "cidr_for_rt" {}
variable "internet_gateway" {}
variable "public1" {}
variable "public2" {}
variable "private1" {
    type = string
}
variable "private2" {
    type = string
}
variable "destination_cidr1" {}
variable "destination_cidr2" {}