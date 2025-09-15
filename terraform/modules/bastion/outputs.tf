# =============================================================================
# OUTPUTS - BASTION HOST
# =============================================================================

output "bastion_instance_id" {
  description = "ID de la instancia bastion"
  value       = aws_instance.bastion.id
}

output "bastion_public_ip" {
  description = "IP pública del bastion host"
  value       = aws_eip.bastion.public_ip
}

output "bastion_private_ip" {
  description = "IP privada del bastion host"
  value       = aws_instance.bastion.private_ip
}

output "bastion_security_group_id" {
  description = "ID del security group del bastion"
  value       = aws_security_group.bastion.id
}

output "bastion_dns_name" {
  description = "Nombre DNS del bastion host"
  value       = aws_instance.bastion.public_dns
}
