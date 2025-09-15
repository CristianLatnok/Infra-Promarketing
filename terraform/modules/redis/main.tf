# AWS REDIS
# =============================================================================

# Subnet Group para ElastiCache
resource "aws_elasticache_subnet_group" "main" {
  name       = "elasticache-subnet-${var.project_name}-${var.operation_name}-${var.num}"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "elasticache-subnet-${var.project_name}-${var.operation_name}-${var.num}"
  }
}

# Parameter Group para Redis
resource "aws_elasticache_parameter_group" "main" {
  family = "redis6.x"
  name   = "redis-params-${var.project_name}-${var.operation_name}-${var.num}"

  parameter {
    name  = "maxmemory-policy"
    value = "allkeys-lru"
  }

  parameter {
    name  = "timeout"
    value = "300"
  }

  tags = {
    Name = "redis-params-${var.project_name}-${var.operation_name}-${var.num}"
  }
}

# ElastiCache Replication Group (Redis Cluster)
resource "aws_elasticache_replication_group" "main" {
  replication_group_id       = "redis-${var.project_name}-${var.operation_name}-${var.num}"
  description                = "Redis cluster for ${var.project_name}-${var.operation_name}"

  node_type                  = var.redis_node_type
  port                       = 6379
  parameter_group_name       = aws_elasticache_parameter_group.main.name
  subnet_group_name          = aws_elasticache_subnet_group.main.name
  security_group_ids         = [var.security_group_id]

  num_cache_clusters         = var.num_cache_clusters
  automatic_failover_enabled = var.automatic_failover_enabled
  multi_az_enabled          = var.multi_az_enabled

  at_rest_encryption_enabled = true
  transit_encryption_enabled = true
  auth_token                 = var.auth_token

  snapshot_retention_limit = var.snapshot_retention_limit
  snapshot_window          = var.snapshot_window
  maintenance_window       = var.maintenance_window

  log_delivery_configuration {
    destination      = aws_cloudwatch_log_group.redis_slow_log.name
    destination_type = "cloudwatch-logs"
    log_format       = "text"
    log_type         = "slow-log"
  }

  tags = {
    Name = "redis-${var.project_name}-${var.operation_name}-${var.num}"
  }
}

# CloudWatch Log Group para Redis Slow Log
resource "aws_cloudwatch_log_group" "redis_slow_log" {
  name              = "/aws/elasticache/redis/${var.project_name}-${var.operation_name}-${var.num}/slow-log"
  retention_in_days = 7

  tags = {
    Name = "redis-slow-log-${var.project_name}-${var.operation_name}-${var.num}"
  }
}

# CloudWatch Log Stream para Redis Slow Log
resource "aws_cloudwatch_log_stream" "redis_slow_log" {
  name           = "slow-log-stream"
  log_group_name = aws_cloudwatch_log_group.redis_slow_log.name
}
