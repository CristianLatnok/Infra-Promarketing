# ALB - ACM
# =============================================================================

# Data source para obtener el certificado ACM
data "aws_acm_certificate" "main" {
  domain      = var.domain_name
  statuses    = ["ISSUED"]
  most_recent = true
}

# Application Load Balancer
resource "aws_lb" "main" {
  name               = "alb-${var.project_name}-${var.operation_name}-${var.num}"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.security_group_id]
  subnets            = var.public_subnet_ids

  enable_deletion_protection = false

  tags = {
    Name = "alb-${var.project_name}-${var.operation_name}-${var.num}"
  }
}

# Target Group para Frontend
resource "aws_lb_target_group" "frontend" {
  name     = "tg-${var.project_name}-${var.operation_name}-${var.num}-frontend"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    enabled             = true
    healthy_threshold   = 2
    unhealthy_threshold = 2
    timeout             = 5
    interval            = 30
    path                = "/"
    matcher             = "200"
    port                = "traffic-port"
    protocol            = "HTTP"
  }

  tags = {
    Name = "tg-${var.project_name}-${var.operation_name}-${var.num}-frontend"
  }
}

# Target Group para Backoffice
resource "aws_lb_target_group" "backoffice" {
  name     = "tg-${var.project_name}-${var.operation_name}-${var.num}-backoffice"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    enabled             = true
    healthy_threshold   = 2
    unhealthy_threshold = 2
    timeout             = 5
    interval            = 30
    path                = "/health"
    matcher             = "200"
    port                = "traffic-port"
    protocol            = "HTTP"
  }

  tags = {
    Name = "tg-${var.project_name}-${var.operation_name}-${var.num}-backoffice"
  }
}

# Target Group para WebAPI
resource "aws_lb_target_group" "webapi" {
  name     = "tg-${var.project_name}-${var.operation_name}-${var.num}-webapi"
  port     = 8080
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    enabled             = true
    healthy_threshold   = 2
    unhealthy_threshold = 2
    timeout             = 5
    interval            = 30
    path                = "/api/health"
    matcher             = "200"
    port                = "traffic-port"
    protocol            = "HTTP"
  }

  tags = {
    Name = "tg-${var.project_name}-${var.operation_name}-${var.num}-webapi"
  }
}

# Target Group para GameAPI
resource "aws_lb_target_group" "gameapi" {
  name     = "tg-${var.project_name}-${var.operation_name}-${var.num}-gameapi"
  port     = 9090
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    enabled             = true
    healthy_threshold   = 2
    unhealthy_threshold = 2
    timeout             = 5
    interval            = 30
    path                = "/game/health"
    matcher             = "200"
    port                = "traffic-port"
    protocol            = "HTTP"
  }

  tags = {
    Name = "tg-${var.project_name}-${var.operation_name}-${var.num}-gameapi"
  }
}

# Listener HTTP (redirige a HTTPS)
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect {
      port        = "443"
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

# Listener HTTPS
resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.main.arn
  port              = "443"
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS-1-2-2017-01"
  certificate_arn   = data.aws_acm_certificate.main.arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.frontend.arn
  }
}

# Listener Rule para Backoffice
resource "aws_lb_listener_rule" "backoffice" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 100

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.backoffice.arn
  }

  condition {
    path_pattern {
      values = ["/backoffice*"]
    }
  }
}

# Listener Rule para WebAPI
resource "aws_lb_listener_rule" "webapi" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 200

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.webapi.arn
  }

  condition {
    path_pattern {
      values = ["/api*"]
    }
  }
}

# Listener Rule para GameAPI
resource "aws_lb_listener_rule" "gameapi" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 300

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.gameapi.arn
  }

  condition {
    path_pattern {
      values = ["/game*"]
    }
  }
}
