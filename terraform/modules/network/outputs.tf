output "vpc_main_id" {
  description = "ID de la VPC principal"
  value       = aws_vpc.main.id
}

output "vpc_data_id" {
  description = "ID de la VPC de datos"
  value       = aws_vpc.data.id
}

output "vpc_main_cidr" {
  description = "CIDR block de la VPC principal"
  value       = aws_vpc.main.cidr_block
}

output "vpc_data_cidr" {
  description = "CIDR block de la VPC de datos"
  value       = aws_vpc.data.cidr_block
}

output "public_subnet_ids" {
  description = "IDs de las subredes públicas"
  value       = aws_subnet.public_main[*].id
}

output "private_subnet_ids" {
  description = "IDs de las subredes privadas"
  value       = aws_subnet.private_main[*].id
}

output "data_subnet_ids" {
  description = "IDs de las subredes de datos"
  value       = aws_subnet.data[*].id
}

output "internet_gateway_id" {
  description = "ID del Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "nat_gateway_id" {
  description = "ID del NAT Gateway"
  value       = aws_nat_gateway.main.id
}

output "vpc_peering_connection_id" {
  description = "ID de la conexión VPC Peering"
  value       = aws_vpc_peering_connection.main_to_data.id
}
