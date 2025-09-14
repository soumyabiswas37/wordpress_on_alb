output "VPC_ID" {
  value = module.vpc.VPC_ID
}

output "Subnet_ID_1" {
  value = module.subnet.Public_SUBNET1
}

output "Subnet_ID_2" {
  value = module.subnet.Public_SUBNET2
}

output "Public_Route_table_ID" {
    value = module.route_table.PUBLIC_ROUTE_TABLE_ID
}

output "Private_Route_table_ID1" {
    value = module.route_table.PRIVATE_ROUTE_TABLE_ID1
}

output "PRIVATE_ROUTE_TABLE_ID2" {
    value = module.route_table.PRIVATE_ROUTE_TABLE_ID2
}

output "Internet_Gateway_ID" {
    value = module.internet_gateway.Internet_gateway_ID
}

output "Autoscaling_Security_Group_ID" {
	  value = module.Security_groups.Autoscaling_Security_Group_ID
}

output "ALB_Security_Group_ID" {
	  value = module.Security_groups.ALB_Security_Group_ID
}

output "LOAD_BALANCER_DNS_NAME" {
    value = module.application_load_balancer.Load_balancer_DNS_Name
}

output "AutoscalingGroupID" {
    value = module.aws_autoscaling.Autoscaling_Group_ID
}

output "AutoscalingGroupName" {
    value = module.aws_autoscaling.Autoscaling_Group_Name
}

output "EFS_DNS_NAME" {
  value = module.filesystem.EFS_DNS_NAME
}

output "EFS_ID" {
  value = module.filesystem.EFS_ID
}

output "EFS_SUBNET_ID" {
  value = module.filesystem.EFS_MOUNT_TARGET_SUBNET_ID
}

output "MOUNT_TARGET_IPV4_ADDRESS" {
  value = module.filesystem.MOUNT_TARGET_IPV4_ADDRESS
}

output "DB_ARN" {
  value = module.database.DB_ARN
}