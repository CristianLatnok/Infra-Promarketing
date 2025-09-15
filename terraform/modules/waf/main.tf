# AWS WAF - PROTECCIÓN DE APLICACIONES WEB
# =============================================================================

# WAF Web ACL
resource "aws_wafv2_web_acl" "main" {
  name  = "waf-${var.project_name}-${var.operation_name}-${var.num}"
  scope = "REGIONAL"
  description = "WAF for ${var.project_name}-${var.operation_name}"

  default_action {
    allow {}
  }

  # Regla para AWS Managed Rules - Common Rule Set
  rule {
    name     = "AWSManagedRulesCommonRuleSet"
    priority = 1

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "CommonRuleSetMetric"
      sampled_requests_enabled   = true
    }
  }

  # Regla para AWS Managed Rules - Known Bad Inputs
  rule {
    name     = "AWSManagedRulesKnownBadInputsRuleSet"
    priority = 2

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesKnownBadInputsRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "KnownBadInputsMetric"
      sampled_requests_enabled   = true
    }
  }

  # Regla para AWS Managed Rules - SQL Injection
  rule {
    name     = "AWSManagedRulesSQLiRuleSet"
    priority = 3

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesSQLiRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "SQLiRuleSetMetric"
      sampled_requests_enabled   = true
    }
  }

  # Regla para AWS Managed Rules - Linux Operating System
  rule {
    name     = "AWSManagedRulesLinuxOperatingSystemRuleSet"
    priority = 4

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesLinuxOperatingSystemRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "LinuxOSRuleSetMetric"
      sampled_requests_enabled   = true
    }
  }

  # Regla personalizada para rate limiting
  rule {
    name     = "RateLimitRule"
    priority = 5

    action {
      block {}
    }

    statement {
      rate_based_statement {
        limit              = 2000
        aggregate_key_type = "IP"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "RateLimitMetric"
      sampled_requests_enabled   = true
    }
  }

  # Regla personalizada para geoblocking (opcional)
  dynamic "rule" {
    for_each = var.enable_geoblocking ? [1] : []
    content {
      name     = "GeoBlockingRule"
      priority = 6

      action {
        block {}
      }

      statement {
        not_statement {
          statement {
            geo_match_statement {
              country_codes = var.allowed_countries
            }
          }
        }
      }

      visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = "GeoBlockingMetric"
        sampled_requests_enabled   = true
      }
    }
  }

  tags = {
    Name        = "waf-${var.project_name}-${var.operation_name}-${var.num}"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Asociación del WAF con el Application Load Balancer
resource "aws_wafv2_web_acl_association" "alb" {
  resource_arn = var.alb_arn
  web_acl_arn  = aws_wafv2_web_acl.main.arn
}

# CloudWatch Log Group para WAF
resource "aws_cloudwatch_log_group" "waf" {
  name              = "/aws/waf/${var.project_name}-${var.operation_name}-${var.num}"
  retention_in_days = 7

  tags = {
    Name        = "log-group-${var.project_name}-${var.operation_name}-${var.num}-waf"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# CloudWatch Log Stream para WAF
resource "aws_cloudwatch_log_stream" "waf" {
  name           = "waf-log-stream"
  log_group_name = aws_cloudwatch_log_group.waf.name
}

# CloudWatch Dashboard para WAF
resource "aws_cloudwatch_dashboard" "waf" {
  dashboard_name = "WAF-${var.project_name}-${var.operation_name}-${var.num}"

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
            ["AWS/WAFV2", "AllowedRequests", "WebACL", aws_wafv2_web_acl.main.name, "Region", var.aws_region],
            [".", "BlockedRequests", ".", ".", ".", "."]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "WAF Requests"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 12
        y      = 0
        width  = 12
        height = 6

        properties = {
          metrics = [
            ["AWS/WAFV2", "CountedRequests", "WebACL", aws_wafv2_web_acl.main.name, "Region", var.aws_region]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "WAF Counted Requests"
          period  = 300
        }
      }
    ]
  })
}
