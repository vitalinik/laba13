resource "aws_lb_target_group" "blue" {
  name     = "cmtr-5bf61784-blue-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = data.aws_vpc.main.id
}

resource "aws_lb_target_group" "green" {
  name     = "cmtr-5bf61784-green-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = data.aws_vpc.main.id
}
resource "aws_lb" "main" {
  name               = "cmtr-5bf61784-lb"
  load_balancer_type = "application"
  subnets            = data.aws_subnets.public.ids
  security_groups    = [data.aws_security_group.lb.id]
}
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type = "forward"

    forward {
      target_group {
        arn    = aws_lb_target_group.blue.arn
        weight = var.blue_weight
      }

      target_group {
        arn    = aws_lb_target_group.green.arn
        weight = var.green_weight
      }
    }
  }
}
resource "aws_autoscaling_group" "blue" {
  vpc_zone_identifier = data.aws_subnets.public.ids
  desired_capacity    = 1
  max_size            = 2
  min_size            = 1

  target_group_arns = [aws_lb_target_group.blue.arn]

  launch_template {
    id      = aws_launch_template.blue.id
    version = "$Latest"
  }
}
resource "aws_autoscaling_group" "green" {
  vpc_zone_identifier = data.aws_subnets.public.ids
  desired_capacity    = 1
  max_size            = 2
  min_size            = 1

  target_group_arns = [aws_lb_target_group.green.arn]

  launch_template {
    id      = aws_launch_template.green.id
    version = "$Latest"
  }
}
