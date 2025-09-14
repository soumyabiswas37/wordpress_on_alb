resource "aws_launch_template" "template1" {
    name = "${terraform.workspace}_lt"
    default_version = "1.0"
    image_id = var.image_id
    instance_type = var.instance_type
    key_name = var.key_name
    network_interfaces {
      security_groups = [var.asg_sg]
      associate_public_ip_address = true
    }
    # user_data = filebase64("${path.module}/userdata.sh")
    tag_specifications {
      resource_type = "instance"
      tags = {
        Name = "${terraform.workspace}_instance"
      }
    }
}

resource "aws_autoscaling_group" "new_asg" {
    name = "${terraform.workspace}-asg"
    launch_template {
      id = aws_launch_template.template1.id
      version = aws_launch_template.template1.latest_version
    }
    vpc_zone_identifier = [var.subnet1, var.subnet2]
    desired_capacity = 2
    max_size = 5
    min_size = 2
    target_group_arns = var.target_group_arns
    health_check_grace_period = 600
    health_check_type = "ELB"
    wait_for_capacity_timeout = "10m"
    enabled_metrics = [
      "GroupMinSize",
      "GroupMaxSize",
      "GroupDesiredCapacity",
      "GroupInServiceInstances",
      "GroupTotalInstances",
      # "ASGAverageCPUUtilization"
    ]
    metrics_granularity = "1Minute"
    tag {
        key = "Name"
        value = "${terraform.workspace}-asg"
        propagate_at_launch = true
    }
    depends_on = [ aws_launch_template.template1 ]
}

resource "aws_autoscaling_policy" "scale_up" {
  name = "${terraform.workspace}_scaleup_policy"
  adjustment_type = "ChangeInCapacity"
  cooldown = "300"
  autoscaling_group_name = aws_autoscaling_group.new_asg.name
  scaling_adjustment = "1"
  policy_type = "SimpleScaling"
  depends_on = [aws_autoscaling_group.new_asg]
}

resource "aws_cloudwatch_metric_alarm" "scaleup_alarm" {
  alarm_name = "${terraform.workspace}_scaleup_alarm"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  metric_name = "CPUUtilization"
  evaluation_periods = 2
  namespace = "AWS/EC2"
  period = "120"
  statistic = "Average"
  threshold = "70"
  dimensions = {
    "AutoscalingGroupName" = aws_autoscaling_group.new_asg.name
  }
  actions_enabled = true
  alarm_actions = [
    aws_autoscaling_policy.scale_up.arn,
    var.sns_arn
    ]
}

resource "aws_autoscaling_policy" "scale_down" {
  name = "${terraform.workspace}_scaledown_policy"
  adjustment_type = "ChangeInCapacity"
  cooldown = "300"
  autoscaling_group_name = aws_autoscaling_group.new_asg.name
  scaling_adjustment = "-1"
  policy_type = "SimpleScaling"
  depends_on = [ aws_autoscaling_group.new_asg ]
}

resource "aws_cloudwatch_metric_alarm" "scaledown_alarm" {
  alarm_name = "${terraform.workspace}_scaledown_alarm"
  comparison_operator = "LessThanOrEqualToThreshold"
  metric_name = "CPUUtilization"
  evaluation_periods = 2
  namespace = "AWS/EC2"
  period = "120"
  statistic = "Average"
  threshold = "40"
  dimensions = {
    "AutoscalingGroupName" = aws_autoscaling_group.new_asg.name
  }
  actions_enabled = true
  alarm_actions = [
    aws_autoscaling_policy.scale_down.arn,
    var.sns_arn
    ]
}