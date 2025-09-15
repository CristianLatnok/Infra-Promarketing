# AWS NETWORK CONFIGUCARION
# =============================================================================

# VPC Principal para Aplicaciones
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_main_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "vpc-${var.project_name}-${var.operation_name}-${var.num}-main"
  }
}

# VPC para Bodega de Datos
resource "aws_vpc" "data" {
  cidr_block           = var.vpc_data_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "vpc-${var.project_name}-${var.operation_name}-${var.num}-data"
  }
}

# Internet Gateway para VPC Principal
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "igw-${var.project_name}-${var.operation_name}-${var.num}"
  }
}

# Elastic IP para NAT Gateway
resource "aws_eip" "nat" {
  domain = "vpc"
  depends_on = [aws_internet_gateway.main]

  tags = {
    Name = "eip-${var.project_name}-${var.operation_name}-${var.num}-nat"
  }
}

# NAT Gateway
resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public_main[0].id
  depends_on    = [aws_internet_gateway.main]

  tags = {
    Name = "nat-${var.project_name}-${var.operation_name}-${var.num}"
  }
}

# Subredes públicas en VPC Principal
resource "aws_subnet" "public_main" {
  count = length(var.availability_zones)

  vpc_id                  = aws_vpc.main.id
  cidr_block              = cidrsubnet(var.vpc_main_cidr, 8, count.index)
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "subnet-${var.project_name}-${var.operation_name}-${var.num}-public-${count.index + 1}"
    Type = "Public"
  }
}

# Subredes privadas en VPC Principal
resource "aws_subnet" "private_main" {
  count = length(var.availability_zones)

  vpc_id            = aws_vpc.main.id
  cidr_block        = cidrsubnet(var.vpc_main_cidr, 8, count.index + 10)
  availability_zone = var.availability_zones[count.index]

  tags = {
    Name = "subnet-${var.project_name}-${var.operation_name}-${var.num}-private-${count.index + 1}"
    Type = "Private"
  }
}

# Subredes en VPC de Datos
resource "aws_subnet" "data" {
  count = length(var.availability_zones)

  vpc_id            = aws_vpc.data.id
  cidr_block        = cidrsubnet(var.vpc_data_cidr, 8, count.index)
  availability_zone = var.availability_zones[count.index]

  tags = {
    Name = "subnet-${var.project_name}-${var.operation_name}-${var.num}-data-${count.index + 1}"
    Type = "Data"
  }
}

# Route Table para subredes públicas
resource "aws_route_table" "public_main" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "rt-${var.project_name}-${var.operation_name}-${var.num}-public"
  }
}

# Route Table para subredes privadas
resource "aws_route_table" "private_main" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main.id
  }

  tags = {
    Name = "rt-${var.project_name}-${var.operation_name}-${var.num}-private"
  }
}

# Route Table para VPC de datos
resource "aws_route_table" "data" {
  vpc_id = aws_vpc.data.id

  tags = {
    Name = "rt-${var.project_name}-${var.operation_name}-${var.num}-data"
  }
}

# Asociaciones de Route Tables con subredes públicas
resource "aws_route_table_association" "public_main" {
  count = length(aws_subnet.public_main)

  subnet_id      = aws_subnet.public_main[count.index].id
  route_table_id = aws_route_table.public_main.id
}

# Asociaciones de Route Tables con subredes privadas
resource "aws_route_table_association" "private_main" {
  count = length(aws_subnet.private_main)

  subnet_id      = aws_subnet.private_main[count.index].id
  route_table_id = aws_route_table.private_main.id
}

# Asociaciones de Route Tables con subredes de datos
resource "aws_route_table_association" "data" {
  count = length(aws_subnet.data)

  subnet_id      = aws_subnet.data[count.index].id
  route_table_id = aws_route_table.data.id
}

# VPC Peering Connection
resource "aws_vpc_peering_connection" "main_to_data" {
  vpc_id      = aws_vpc.main.id
  peer_vpc_id = aws_vpc.data.id
  auto_accept = true

  tags = {
    Name = "peering-${var.project_name}-${var.operation_name}-${var.num}-main-to-data"
  }
}

# Route en VPC principal hacia VPC de datos
resource "aws_route" "main_to_data" {
  route_table_id            = aws_route_table.private_main.id
  destination_cidr_block    = var.vpc_data_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.main_to_data.id
}

# Route en VPC de datos hacia VPC principal
resource "aws_route" "data_to_main" {
  route_table_id            = aws_route_table.data.id
  destination_cidr_block    = var.vpc_main_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.main_to_data.id
}
