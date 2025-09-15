# Security Group para Application Load Balancer
resource "aws_security_group" "alb" {
  name_prefix = "sg-${var.project_name}-${var.operation_name}-${var.num}-alb-"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sg-${var.project_name}-${var.operation_name}-${var.num}-alb"
  }
}

# Security Group para servidores EC2
resource "aws_security_group" "ec2" {
  name_prefix = "sg-${var.project_name}-${var.operation_name}-${var.num}-ec2-"
  vpc_id      = var.vpc_id

  ingress {
    description     = "HTTP desde ALB"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  ingress {
    description     = "HTTPS desde ALB"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  ingress {
    description     = "API desde ALB"
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  ingress {
    description     = "Game API desde ALB"
    from_port       = 9090
    to_port         = 9090
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  ingress {
    description     = "SSH desde Bastion"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [var.bastion_security_group_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sg-${var.project_name}-${var.operation_name}-${var.num}-ec2"
  }
}

# Security Group para Redis
resource "aws_security_group" "redis" {
  name_prefix = "sg-${var.project_name}-${var.operation_name}-${var.num}-redis-"
  vpc_id      = var.vpc_id

  ingress {
    description     = "Redis desde EC2"
    from_port       = 6379
    to_port         = 6379
    protocol        = "tcp"
    security_groups = [aws_security_group.ec2.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sg-${var.project_name}-${var.operation_name}-${var.num}-redis"
  }
}

# Security Group para RDS
resource "aws_security_group" "rds" {
  name_prefix = "sg-${var.project_name}-${var.operation_name}-${var.num}-rds-"
  vpc_id      = var.data_vpc_id

  ingress {
    description     = "PostgreSQL desde EC2"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.ec2.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sg-${var.project_name}-${var.operation_name}-${var.num}-rds"
  }
}

# Security Group para CloudFront
resource "aws_security_group" "cloudfront" {
  name_prefix = "sg-${var.project_name}-${var.operation_name}-${var.num}-cloudfront-"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTPS desde CloudFront"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sg-${var.project_name}-${var.operation_name}-${var.num}-cloudfront"
  }
}
