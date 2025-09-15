# BASTION HOST - ACCESO SSH SEGURO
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

# Security Group para Bastion Host
resource "aws_security_group" "bastion" {
  name_prefix = "sg-${var.project_name}-${var.operation_name}-${var.num}-bastion-"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH desde IPs específicas"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.allowed_ssh_cidrs
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "sg-${var.project_name}-${var.operation_name}-${var.num}-bastion"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Elastic IP para Bastion Host
resource "aws_eip" "bastion" {
  domain = "vpc"
  instance = aws_instance.bastion.id

  tags = {
    Name        = "eip-${var.project_name}-${var.operation_name}-${var.num}-bastion"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Instancia Bastion Host
resource "aws_instance" "bastion" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  key_name               = var.key_name
  subnet_id              = var.public_subnet_id
  vpc_security_group_ids = [aws_security_group.bastion.id]

  user_data = base64encode(templatefile("${path.module}/user_data.sh", {
    project_name = var.project_name
    operation_name = var.operation_name
  }))

  tags = {
    Name        = "ec2-${var.project_name}-${var.operation_name}-${var.num}-bastion"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    Type        = "Bastion"
  }
}

# CloudWatch Log Group para Bastion
resource "aws_cloudwatch_log_group" "bastion" {
  name              = "/aws/ec2/bastion/${var.project_name}-${var.operation_name}-${var.num}"
  retention_in_days = 7

  tags = {
    Name        = "log-group-${var.project_name}-${var.operation_name}-${var.num}-bastion"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
