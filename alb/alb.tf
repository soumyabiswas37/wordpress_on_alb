resource "aws_lb" "webserver_lb" {
    name = "webportal-application-test"
    security_groups = ["${var.alb_sg}"]
    load_balancer_type = "application"
    enable_zonal_shift = true
    idle_timeout = 200
    subnets = var.subnets
    tags = {
      Environment = "${terraform.workspace}"
    }
}

resource "aws_lb_target_group" "target1" {
    name = "target1-pprd"
    port = 80
    protocol = "HTTP"
    vpc_id = var.vpc_id
    target_type = "instance"
    health_check {
      enabled = true
      healthy_threshold = 5
      interval = 60
      # path = "/wp-admin/setup-config.php"
      path = "/"
      port = 80
      protocol = "HTTP"
      timeout = 5
      matcher = "200-399"
    }
}

resource "aws_lb_listener" "new_listener" {
  load_balancer_arn = aws_lb.webserver_lb.arn
  port = "80"
  protocol = "HTTP"
  default_action {
    type = "forward"
    target_group_arn = aws_lb_target_group.target1.arn
  }
}