# AWS EC2
# =============================================================================

# Data source para obtener la AMI más reciente de Amazon Linux 2
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# User data para configurar las instancias
locals {
  user_data = base64encode(templatefile("${path.module}/user_data.sh", {
    project_name = var.project_name
    operation_name = var.operation_name
  }))
}

# Launch Template para las instancias
resource "aws_launch_template" "app" {
  name_prefix   = "lt-${var.project_name}-${var.operation_name}-${var.num}-"
  image_id      = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [var.security_group_id]

  user_data = local.user_data

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "ec2-${var.project_name}-${var.operation_name}-${var.num}-app"
    }
  }

  tags = {
    Name = "lt-${var.project_name}-${var.operation_name}-${var.num}-app"
  }
}

# Auto Scaling Group para Frontend
resource "aws_autoscaling_group" "frontend" {
  name                = "asg-${var.project_name}-${var.operation_name}-${var.num}-frontend"
  vpc_zone_identifier = var.private_subnet_ids
  target_group_arns   = [var.frontend_target_group_arn]
  health_check_type   = "ELB"
  health_check_grace_period = 300

  min_size         = var.frontend_min_size
  max_size         = var.frontend_max_size
  desired_capacity = var.frontend_desired_capacity

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "ec2-${var.project_name}-${var.operation_name}-${var.num}-frontend"
    propagate_at_launch = true
  }

  tag {
    key                 = "Service"
    value               = "frontend"
    propagate_at_launch = true
  }
}

# Auto Scaling Group para Backoffice
resource "aws_autoscaling_group" "backoffice" {
  name                = "asg-${var.project_name}-${var.operation_name}-${var.num}-backoffice"
  vpc_zone_identifier = var.private_subnet_ids
  target_group_arns   = [var.backoffice_target_group_arn]
  health_check_type   = "ELB"
  health_check_grace_period = 300

  min_size         = var.backoffice_min_size
  max_size         = var.backoffice_max_size
  desired_capacity = var.backoffice_desired_capacity

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "ec2-${var.project_name}-${var.operation_name}-${var.num}-backoffice"
    propagate_at_launch = true
  }

  tag {
    key                 = "Service"
    value               = "backoffice"
    propagate_at_launch = true
  }
}

# Auto Scaling Group para WebAPI
resource "aws_autoscaling_group" "webapi" {
  name                = "asg-${var.project_name}-${var.operation_name}-${var.num}-webapi"
  vpc_zone_identifier = var.private_subnet_ids
  target_group_arns   = [var.webapi_target_group_arn]
  health_check_type   = "ELB"
  health_check_grace_period = 300

  min_size         = var.webapi_min_size
  max_size         = var.webapi_max_size
  desired_capacity = var.webapi_desired_capacity

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "ec2-${var.project_name}-${var.operation_name}-${var.num}-webapi"
    propagate_at_launch = true
  }

  tag {
    key                 = "Service"
    value               = "webapi"
    propagate_at_launch = true
  }
}

# Auto Scaling Group para GameAPI
resource "aws_autoscaling_group" "gameapi" {
  name                = "asg-${var.project_name}-${var.operation_name}-${var.num}-gameapi"
  vpc_zone_identifier = var.private_subnet_ids
  target_group_arns   = [var.gameapi_target_group_arn]
  health_check_type   = "ELB"
  health_check_grace_period = 300

  min_size         = var.gameapi_min_size
  max_size         = var.gameapi_max_size
  desired_capacity = var.gameapi_desired_capacity

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "ec2-${var.project_name}-${var.operation_name}-${var.num}-gameapi"
    propagate_at_launch = true
  }

  tag {
    key                 = "Service"
    value               = "gameapi"
    propagate_at_launch = true
  }
}

# =============================================================================
# POLÍTICAS DE ESCALABILIDAD AUTOMÁTICA OPTIMIZADAS
# =============================================================================

# Política de Scale Up para Frontend
resource "aws_autoscaling_policy" "frontend_scale_up" {
  name                   = "frontend-scale-up-${var.project_name}-${var.operation_name}-${var.num}"
  scaling_adjustment     = 1
  adjustment_type        = "ChangeInCapacity"
  cooldown               = 300
  autoscaling_group_name = aws_autoscaling_group.frontend.name
}

# Política de Scale Down para Frontend
resource "aws_autoscaling_policy" "frontend_scale_down" {
  name                   = "frontend-scale-down-${var.project_name}-${var.operation_name}-${var.num}"
  scaling_adjustment     = -1
  adjustment_type        = "ChangeInCapacity"
  cooldown               = 300
  autoscaling_group_name = aws_autoscaling_group.frontend.name
}

# CloudWatch Alarm para Scale Up Frontend
resource "aws_cloudwatch_metric_alarm" "frontend_cpu_high" {
  alarm_name          = "frontend-cpu-high-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "70"
  alarm_description   = "This metric monitors frontend cpu utilization"
  alarm_actions       = [aws_autoscaling_policy.frontend_scale_up.arn]

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.frontend.name
  }
}

# CloudWatch Alarm para Scale Down Frontend
resource "aws_cloudwatch_metric_alarm" "frontend_cpu_low" {
  alarm_name          = "frontend-cpu-low-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = "3"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "20"
  alarm_description   = "This metric monitors frontend cpu utilization"
  alarm_actions       = [aws_autoscaling_policy.frontend_scale_down.arn]

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.frontend.name
  }
}

# Política de Scale Up para WebAPI
resource "aws_autoscaling_policy" "webapi_scale_up" {
  name                   = "webapi-scale-up-${var.project_name}-${var.operation_name}-${var.num}"
  scaling_adjustment     = 1
  adjustment_type        = "ChangeInCapacity"
  cooldown               = 300
  autoscaling_group_name = aws_autoscaling_group.webapi.name
}

# Política de Scale Down para WebAPI
resource "aws_autoscaling_policy" "webapi_scale_down" {
  name                   = "webapi-scale-down-${var.project_name}-${var.operation_name}-${var.num}"
  scaling_adjustment     = -1
  adjustment_type        = "ChangeInCapacity"
  cooldown               = 300
  autoscaling_group_name = aws_autoscaling_group.webapi.name
}

# CloudWatch Alarm para Scale Up WebAPI
resource "aws_cloudwatch_metric_alarm" "webapi_cpu_high" {
  alarm_name          = "webapi-cpu-high-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "70"
  alarm_description   = "This metric monitors webapi cpu utilization"
  alarm_actions       = [aws_autoscaling_policy.webapi_scale_up.arn]

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.webapi.name
  }
}

# CloudWatch Alarm para Scale Down WebAPI
resource "aws_cloudwatch_metric_alarm" "webapi_cpu_low" {
  alarm_name          = "webapi-cpu-low-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = "3"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "20"
  alarm_description   = "This metric monitors webapi cpu utilization"
  alarm_actions       = [aws_autoscaling_policy.webapi_scale_down.arn]

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.webapi.name
  }
}

# Política de Scale Up para GameAPI
resource "aws_autoscaling_policy" "gameapi_scale_up" {
  name                   = "gameapi-scale-up-${var.project_name}-${var.operation_name}-${var.num}"
  scaling_adjustment     = 1
  adjustment_type        = "ChangeInCapacity"
  cooldown               = 300
  autoscaling_group_name = aws_autoscaling_group.gameapi.name
}

# Política de Scale Down para GameAPI
resource "aws_autoscaling_policy" "gameapi_scale_down" {
  name                   = "gameapi-scale-down-${var.project_name}-${var.operation_name}-${var.num}"
  scaling_adjustment     = -1
  adjustment_type        = "ChangeInCapacity"
  cooldown               = 300
  autoscaling_group_name = aws_autoscaling_group.gameapi.name
}

# CloudWatch Alarm para Scale Up GameAPI
resource "aws_cloudwatch_metric_alarm" "gameapi_cpu_high" {
  alarm_name          = "gameapi-cpu-high-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "70"
  alarm_description   = "This metric monitors gameapi cpu utilization"
  alarm_actions       = [aws_autoscaling_policy.gameapi_scale_up.arn]

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.gameapi.name
  }
}

# CloudWatch Alarm para Scale Down GameAPI
resource "aws_cloudwatch_metric_alarm" "gameapi_cpu_low" {
  alarm_name          = "gameapi-cpu-low-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = "3"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "20"
  alarm_description   = "This metric monitors gameapi cpu utilization"
  alarm_actions       = [aws_autoscaling_policy.gameapi_scale_down.arn]

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.gameapi.name
  }
}
