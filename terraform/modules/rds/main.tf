# AWS RDS
# =============================================================================

# Subnet Group para RDS
resource "aws_db_subnet_group" "main" {
  name       = "dbsubnet-${var.project_name}-${var.operation_name}-${var.num}"
  subnet_ids = var.data_subnet_ids

  tags = {
    Name = "dbsubnet-${var.project_name}-${var.operation_name}-${var.num}"
  }
}

# Parameter Group para PostgreSQL
resource "aws_db_parameter_group" "main" {
  family = "postgres13"
  name   = "pg-${var.project_name}-${var.operation_name}-${var.num}"

  parameter {
    name  = "log_statement"
    value = "all"
  }

  parameter {
    name  = "log_min_duration_statement"
    value = "1000"
  }

  tags = {
    Name = "pg-${var.project_name}-${var.operation_name}-${var.num}"
  }
}

# RDS Instance
resource "aws_db_instance" "main" {
  identifier = "rds-${var.project_name}-${var.operation_name}-${var.num}"

  engine         = "postgres"
  engine_version = var.db_engine_version
  instance_class = var.db_instance_class

  allocated_storage     = var.db_allocated_storage
  max_allocated_storage = var.db_allocated_storage * 2
  storage_type          = "gp2"
  storage_encrypted     = true

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  vpc_security_group_ids = [var.security_group_id]
  db_subnet_group_name   = aws_db_subnet_group.main.name
  parameter_group_name   = aws_db_parameter_group.main.name

  backup_retention_period = 7
  backup_window          = "03:00-04:00"
  maintenance_window     = "sun:04:00-sun:05:00"

  skip_final_snapshot = var.skip_final_snapshot
  deletion_protection = var.deletion_protection

  performance_insights_enabled = true
  monitoring_interval         = 60
  monitoring_role_arn        = aws_iam_role.rds_enhanced_monitoring.arn

  tags = {
    Name = "rds-${var.project_name}-${var.operation_name}-${var.num}"
  }
}

# IAM Role para Enhanced Monitoring
resource "aws_iam_role" "rds_enhanced_monitoring" {
  name = "rds-enhanced-monitoring-${var.project_name}-${var.operation_name}-${var.num}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "monitoring.rds.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name = "rds-enhanced-monitoring-${var.project_name}-${var.operation_name}-${var.num}"
  }
}

# IAM Policy Attachment para Enhanced Monitoring
resource "aws_iam_role_policy_attachment" "rds_enhanced_monitoring" {
  role       = aws_iam_role.rds_enhanced_monitoring.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonRDSEnhancedMonitoringRole"
}
