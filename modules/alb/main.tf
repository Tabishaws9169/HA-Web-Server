# ALB
resource "aws_lb" "alb" {
  name               = "ApplicationLoadBalancer"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.sg_id]
  subnets            = var.subnets

  enable_deletion_protection = false # Never leave it as true !!
  tags = {
    Environment = "production"
  }
}
# LISTENER
resource "aws_lb_listener" "front_end" {
  load_balancer_arn = aws_lb.alb.arn
  port              = "80"
  protocol          = "HTTP"
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
}
# TARGET GROUP
resource "aws_lb_target_group" "tg" {
  name     = "TargetGroup"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id
}
# TARGET GROUP ATTACHMENTS

resource "aws_lb_target_group_attachment" "tga" {
  count            = length(var.ec2-instance)
  target_group_arn = aws_lb_target_group.tg.arn
  target_id        = var.ec2-instance[count.index]
  port             = 80
}