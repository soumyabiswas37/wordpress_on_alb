vpc_cidr_block = "10.20.0.0/16"
cidr1 = "10.20.30.0/24" 
cidr2 = "10.20.31.0/24"
private_cidr1 = "10.20.35.0/24"
private_cidr2 = "10.20.36.0/24"
destination_cidr1 = "0.0.0.0/0"
destination_cidr2 = "0.0.0.0/0"

az1 = "us-east-1a"
az2 = "us-east-1e"
route_cidr = "0.0.0.0/0"
alb_cidr = "0.0.0.0/0"
alb_from_port1 = "80"
alb_from_port2 = "443"

nfs_port = "2049"

image_id = "ami-0150ccaf51ab55a51"
instance_type = "t2.micro"
key_name = "new_key_1"
from_port1 = "80"
from_port2 = "22"
outbound_cidr = "0.0.0.0/0"
asg_az1 = "us-east-1a"
asg_az2 = "us-east-1e"

sns_endpoint = [ "soumyabiswas37@gmail.com", "soumyabiswas2020.qi@gmail.com" ]

db_instance_class = "db.t3.micro"
db_storage = "10"
parameter_group_name = "default.mysql8.0"
db_engine = "mysql"
engine_version = "8.0.41"
dblogin_user_name = "admin"