output "redis_replication_group_id" {
  description = "ID del Replication Group de Redis"
  value       = aws_elasticache_replication_group.main.id
}

output "redis_primary_endpoint" {
  description = "Endpoint primario de Redis"
  value       = aws_elasticache_replication_group.main.primary_endpoint_address
}

output "redis_reader_endpoint" {
  description = "Endpoint de lectura de Redis"
  value       = aws_elasticache_replication_group.main.reader_endpoint_address
}

output "redis_port" {
  description = "Puerto de Redis"
  value       = aws_elasticache_replication_group.main.port
}

output "redis_cluster_id" {
  description = "ID del cluster Redis"
  value       = aws_elasticache_replication_group.main.replication_group_id
}

output "redis_subnet_group_id" {
  description = "ID del Subnet Group de Redis"
  value       = aws_elasticache_subnet_group.main.id
}

output "redis_parameter_group_id" {
  description = "ID del Parameter Group de Redis"
  value       = aws_elasticache_parameter_group.main.id
}
