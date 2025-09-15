# CLOUDWATCH 
# =============================================================================

# SNS Topic para notificaciones
resource "aws_sns_topic" "alerts" {
  name = "sns-${var.project_name}-${var.operation_name}-${var.num}-alerts"

  tags = {
    Name        = "sns-${var.project_name}-${var.operation_name}-${var.num}-alerts"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# SNS Topic Subscription (email)
resource "aws_sns_topic_subscription" "email" {
  count     = var.alert_email != "" ? 1 : 0
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}


# MÉTRICAS CRÍTICAS DE EC2 (5 métricas)

# 1. Alta utilización de CPU
resource "aws_cloudwatch_metric_alarm" "high_cpu_utilization" {
  alarm_name          = "high-cpu-utilization-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "80"
  alarm_description   = "Alta utilización de CPU en instancias EC2"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-high-cpu"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 2. Baja utilización de CPU (para scale down)
resource "aws_cloudwatch_metric_alarm" "low_cpu_utilization" {
  alarm_name          = "low-cpu-utilization-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = "3"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "20"
  alarm_description   = "Baja utilización de CPU en instancias EC2"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-low-cpu"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 3. Estado de instancias EC2
resource "aws_cloudwatch_metric_alarm" "ec2_instance_status" {
  alarm_name          = "ec2-instance-status-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "StatusCheckFailed"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Maximum"
  threshold           = "0"
  alarm_description   = "Estado de salud de instancias EC2"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-ec2-status"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 4. Utilización de memoria (si está disponible)
resource "aws_cloudwatch_metric_alarm" "high_memory_utilization" {
  count               = var.enable_detailed_monitoring ? 1 : 0
  alarm_name          = "high-memory-utilization-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "MemoryUtilization"
  namespace           = "CWAgent"
  period              = "300"
  statistic           = "Average"
  threshold           = "85"
  alarm_description   = "Alta utilización de memoria"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-high-memory"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 5. Utilización de disco
resource "aws_cloudwatch_metric_alarm" "high_disk_utilization" {
  count               = var.enable_detailed_monitoring ? 1 : 0
  alarm_name          = "high-disk-utilization-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "DiskSpaceUtilization"
  namespace           = "CWAgent"
  period              = "300"
  statistic           = "Average"
  threshold           = "90"
  alarm_description   = "Alta utilización de disco"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    AutoScalingGroupName = var.asg_name
    device               = "/dev/xvda1"
    fstype              = "xfs"
    path                = "/"
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-high-disk"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}


# MÉTRICAS CRÍTICAS DE ALB (3 métricas)

# 6. Target Response Time
resource "aws_cloudwatch_metric_alarm" "alb_target_response_time" {
  alarm_name          = "alb-target-response-time-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "TargetResponseTime"
  namespace           = "AWS/ApplicationELB"
  period              = "300"
  statistic           = "Average"
  threshold           = "2"
  alarm_description   = "Tiempo de respuesta alto en ALB"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-alb-response-time"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 7. HTTP 5xx Errors
resource "aws_cloudwatch_metric_alarm" "alb_5xx_errors" {
  alarm_name          = "alb-5xx-errors-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "HTTPCode_Target_5XX_Count"
  namespace           = "AWS/ApplicationELB"
  period              = "300"
  statistic           = "Sum"
  threshold           = "10"
  alarm_description   = "Alto número de errores 5xx en ALB"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-alb-5xx-errors"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 8. Target Health
resource "aws_cloudwatch_metric_alarm" "alb_target_health" {
  alarm_name          = "alb-target-health-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "HealthyHostCount"
  namespace           = "AWS/ApplicationELB"
  period              = "300"
  statistic           = "Average"
  threshold           = "1"
  alarm_description   = "Bajo número de targets saludables en ALB"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    TargetGroup  = var.target_group_arn_suffix
    LoadBalancer = var.alb_arn_suffix
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-alb-target-health"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}


# MÉTRICAS CRÍTICAS DE RDS (3 métricas)

# 9. RDS CPU Utilization
resource "aws_cloudwatch_metric_alarm" "rds_cpu_utilization" {
  alarm_name          = "rds-cpu-utilization-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/RDS"
  period              = "300"
  statistic           = "Average"
  threshold           = "80"
  alarm_description   = "Alta utilización de CPU en RDS"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    DBInstanceIdentifier = var.rds_instance_id
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-rds-cpu"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 10. RDS Database Connections
resource "aws_cloudwatch_metric_alarm" "rds_database_connections" {
  alarm_name          = "rds-database-connections-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "DatabaseConnections"
  namespace           = "AWS/RDS"
  period              = "300"
  statistic           = "Average"
  threshold           = "80"
  alarm_description   = "Alto número de conexiones a la base de datos"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    DBInstanceIdentifier = var.rds_instance_id
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-rds-connections"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 11. RDS Free Storage
resource "aws_cloudwatch_metric_alarm" "rds_free_storage_space" {
  alarm_name          = "rds-free-storage-space-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = "1"
  metric_name         = "FreeStorageSpace"
  namespace           = "AWS/RDS"
  period              = "300"
  statistic           = "Average"
  threshold           = "2000000000" # 2GB
  alarm_description   = "Poco espacio libre en almacenamiento RDS"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    DBInstanceIdentifier = var.rds_instance_id
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-rds-storage"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}


# MÉTRICAS CRÍTICAS DE REDIS (2 métricas)

# 12. Redis CPU Utilization
resource "aws_cloudwatch_metric_alarm" "redis_cpu_utilization" {
  alarm_name          = "redis-cpu-utilization-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/ElastiCache"
  period              = "300"
  statistic           = "Average"
  threshold           = "80"
  alarm_description   = "Alta utilización de CPU en Redis"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    CacheClusterId = var.redis_cluster_id
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-redis-cpu"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 13. Redis Memory Utilization
resource "aws_cloudwatch_metric_alarm" "redis_memory_utilization" {
  alarm_name          = "redis-memory-utilization-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "DatabaseMemoryUsagePercentage"
  namespace           = "AWS/ElastiCache"
  period              = "300"
  statistic           = "Average"
  threshold           = "85"
  alarm_description   = "Alta utilización de memoria en Redis"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    CacheClusterId = var.redis_cluster_id
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-redis-memory"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}


# MÉTRICAS CRÍTICAS DE S3 (2 métricas)

# 14. S3 Bucket Size
resource "aws_cloudwatch_metric_alarm" "s3_bucket_size" {
  alarm_name          = "s3-bucket-size-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "BucketSizeBytes"
  namespace           = "AWS/S3"
  period              = "86400" # 24 hours
  statistic           = "Average"
  threshold           = "10000000000" # 10GB
  alarm_description   = "Tamaño del bucket S3 alto"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    BucketName = "promarketing-casino-online-001-static-content"
    StorageType = "StandardStorage"
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-s3-bucket-size"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 15. S3 Number of Objects
resource "aws_cloudwatch_metric_alarm" "s3_number_of_objects" {
  alarm_name          = "s3-number-of-objects-${var.project_name}-${var.operation_name}-${var.num}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "NumberOfObjects"
  namespace           = "AWS/S3"
  period              = "86400" # 24 hours
  statistic           = "Average"
  threshold           = "1000000" # 1M objects
  alarm_description   = "Alto número de objetos en bucket S3"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    BucketName = "promarketing-casino-online-001-static-content"
    StorageType = "AllStorageTypes"
  }

  tags = {
    Name        = "alarm-${var.project_name}-${var.operation_name}-${var.num}-s3-objects"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}


# DASHBOARD DE CLOUDWATCH
resource "aws_cloudwatch_dashboard" "main" {
  dashboard_name = "casino-online-${var.project_name}-${var.operation_name}-${var.num}"

  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "metric"
        x      = 0
        y      = 0
        width  = 12
        height = 6

        properties = {
          metrics = [
            ["AWS/EC2", "CPUUtilization", "AutoScalingGroupName", var.asg_name],
            [".", "StatusCheckFailed", ".", "."]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "EC2 Metrics"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 6
        width  = 12
        height = 6

        properties = {
          metrics = [
            ["AWS/ApplicationELB", "TargetResponseTime", "LoadBalancer", var.alb_arn_suffix],
            [".", "HTTPCode_Target_5XX_Count", ".", "."]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "ALB Metrics"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 12
        width  = 12
        height = 6

        properties = {
          metrics = [
            ["AWS/RDS", "CPUUtilization", "DBInstanceIdentifier", var.rds_instance_id],
            [".", "DatabaseConnections", ".", "."]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "RDS Metrics"
          period  = 300
        }
      }
    ]
  })
}