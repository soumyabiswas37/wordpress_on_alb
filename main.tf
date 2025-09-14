module "vpc" {
    source = "./vpc"
    vpc_cidr_block = var.vpc_cidr_block
}


module "subnet" {
    source = "./subnet"
    vpc_id = module.vpc.VPC_ID
    cidr1 = var.cidr1
    cidr2 = var.cidr2
    private_cidr1 = var.private_cidr1
    private_cidr2 = var.private_cidr2
    az1 = var.az1
    az2 = var.az2
    depends_on = [ module.vpc ]
}

module "internet_gateway" {
    source = "./igw"
    vpc_id = module.vpc.VPC_ID
    depends_on = [ module.subnet ]
}

module "route_table" {
    source = "./route_table"
    vpc_id = module.vpc.VPC_ID
    cidr_for_rt = var.route_cidr
    internet_gateway = module.internet_gateway.Internet_gateway_ID
    public1 = module.subnet.Public_SUBNET1
    public2 = module.subnet.Public_SUBNET2
    private1 = "${module.subnet.Private_SUBNET1}"
    private2 = "${module.subnet.Private_SUBNET2}"
    destination_cidr1 = var.destination_cidr1
    destination_cidr2 = var.destination_cidr2
    depends_on = [ module.subnet, module.internet_gateway ]
}

module "Security_groups" {
    source = "./security_groups"
    vpc_id = module.vpc.VPC_ID
    inbound_cidr = var.alb_cidr
    from_port1 = var.from_port1
    from_port2 = var.from_port2
	outbound_cidr = var.outbound_cidr
    ec2_from_port1 = var.from_port1
    ec2_from_port2 = var.from_port2
    ec2_inbound_cidr = var.outbound_cidr
    alb_cidr = var.alb_cidr
    alb_from_port1 = var.alb_from_port1
    alb_from_port2 = var.alb_from_port2
    depends_on = [ module.route_table ]
}

module "filesystem" {
    source = "./efs"
    vpc_id = module.vpc.VPC_ID
    nfs_port = var.nfs_port
    subnet = ["${module.subnet.Public_SUBNET1}", "${module.subnet.Public_SUBNET2}"]
    outbound_cidr = var.outbound_cidr
    asg_sg = module.Security_groups.Autoscaling_Security_Group_ID
    ec2_sg = module.Security_groups.Test_Instance_Security_Group
    depends_on = [ module.vpc, module.subnet, module.internet_gateway, module.route_table, module.Security_groups]
}

module "test_instance" {
    source = "./ec2"
    ami_id = var.image_id
    key_name = var.key_name
    instance_type = var.instance_type
    subnet1 = module.subnet.Public_SUBNET1
    subnet2 = module.subnet.Public_SUBNET2
    az1 = var.az1
    efs_dns = module.filesystem.EFS_DNS_NAME
    test_sg_id = module.Security_groups.Test_Instance_Security_Group
    depends_on = [ module.filesystem ]
}

resource "aws_ec2_instance_state" "change_state" {
    instance_id = module.test_instance.TEST_INSTANCE_ID
    state = "stopped"
    depends_on = [ module.test_instance ]
}

module "application_load_balancer" {
    source = "./alb"
    vpc_id = module.vpc.VPC_ID
    subnets = [module.subnet.Public_SUBNET1, module.subnet.Public_SUBNET2]
    alb_sg = module.Security_groups.ALB_Security_Group_ID
    depends_on = [ aws_ec2_instance_state.change_state ]
}

module "sns_topic" {
    source = "./sns_topic"
    sns_endpoint = var.sns_endpoint
    depends_on = [ module.application_load_balancer]
}

module "aws_autoscaling" {
    source = "./asg"
    image_id = module.test_instance.AMI_ID
    instance_type = var.instance_type
    key_name = var.key_name
    target_group_arns = ["${module.application_load_balancer.target_group_arn}"]
    asg_az1 = var.asg_az1
    asg_az2 = var.asg_az2
    # sns_endpoint = var.sns_endpoint
    sns_arn = module.sns_topic.sns_arn
    subnet1 = module.subnet.Public_SUBNET1
    subnet2 = module.subnet.Public_SUBNET2
    asg_sg = module.Security_groups.Autoscaling_Security_Group_ID
    depends_on = [ module.application_load_balancer, module.test_instance, module.sns_topic ]
}

module "database" {
    source = "./rds"
    vpc = module.vpc.VPC_ID
    public_subnet_cidr1 = var.cidr1
    public_subnet_cidr2 = var.cidr2
    private_subnet_id1 = module.subnet.Private_SUBNET1
    private_subnet_id2 = module.subnet.Private_SUBNET2
    outbound_cidr = var.outbound_cidr
    db_instance_class = var.db_instance_class
    db_storage = var.db_storage
    parameter_group_name = var.parameter_group_name
    db_engine = var.db_engine
    engine_version = var.engine_version
    dblogin_user_name = "${var.dblogin_user_name}"
    # dblogin_password = "${var.dblogin_password}"
    depends_on = [ module.aws_autoscaling ]
}