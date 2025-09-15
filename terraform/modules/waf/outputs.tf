# =============================================================================
# OUTPUTS - AWS WAF
# =============================================================================

output "waf_web_acl_arn" {
  description = "ARN del Web ACL de WAF"
  value       = aws_wafv2_web_acl.main.arn
}

output "waf_web_acl_id" {
  description = "ID del Web ACL de WAF"
  value       = aws_wafv2_web_acl.main.id
}

output "waf_web_acl_name" {
  description = "Nombre del Web ACL de WAF"
  value       = aws_wafv2_web_acl.main.name
}

output "waf_dashboard_url" {
  description = "URL del dashboard de CloudWatch para WAF"
  value       = "https://${var.aws_region}.console.aws.amazon.com/cloudwatch/home?region=${var.aws_region}#dashboards:name=${aws_cloudwatch_dashboard.waf.dashboard_name}"
}
