# =============================================================================
# OUTPUTS - CLOUDWATCH MONITORING
# =============================================================================

output "sns_topic_arn" {
  description = "ARN del SNS Topic para alertas"
  value       = aws_sns_topic.alerts.arn
}

output "dashboard_url" {
  description = "URL del dashboard principal de CloudWatch"
  value       = "https://${var.aws_region}.console.aws.amazon.com/cloudwatch/home?region=${var.aws_region}#dashboards:name=${aws_cloudwatch_dashboard.main.dashboard_name}"
}

output "alarm_names" {
  description = "Nombres de las alarmas creadas"
  value = [
    aws_cloudwatch_metric_alarm.high_cpu_utilization.alarm_name,
    aws_cloudwatch_metric_alarm.high_memory_utilization.alarm_name,
    aws_cloudwatch_metric_alarm.high_disk_utilization.alarm_name,
    aws_cloudwatch_metric_alarm.alb_health_check_failed.alarm_name,
    aws_cloudwatch_metric_alarm.rds_cpu_utilization.alarm_name,
    aws_cloudwatch_metric_alarm.rds_free_storage.alarm_name,
    aws_cloudwatch_metric_alarm.redis_cpu_utilization.alarm_name
  ]
}
