output "alb_id" {
  description = "ID del Application Load Balancer"
  value       = aws_lb.main.id
}

output "alb_arn" {
  description = "ARN del Application Load Balancer"
  value       = aws_lb.main.arn
}

output "alb_dns_name" {
  description = "Nombre DNS del Application Load Balancer"
  value       = aws_lb.main.dns_name
}

output "alb_arn_suffix" {
  description = "Suffix del ARN del Application Load Balancer"
  value       = aws_lb.main.arn_suffix
}

output "alb_zone_id" {
  description = "ID de la zona del Application Load Balancer"
  value       = aws_lb.main.zone_id
}

output "frontend_target_group_arn" {
  description = "ARN del Target Group de Frontend"
  value       = aws_lb_target_group.frontend.arn
}

output "backoffice_target_group_arn" {
  description = "ARN del Target Group de Backoffice"
  value       = aws_lb_target_group.backoffice.arn
}

output "webapi_target_group_arn" {
  description = "ARN del Target Group de WebAPI"
  value       = aws_lb_target_group.webapi.arn
}

output "gameapi_target_group_arn" {
  description = "ARN del Target Group de GameAPI"
  value       = aws_lb_target_group.gameapi.arn
}

output "frontend_target_group_arn_suffix" {
  description = "Suffix del ARN del Target Group para Frontend"
  value       = aws_lb_target_group.frontend.arn_suffix
}

output "https_listener_arn" {
  description = "ARN del listener HTTPS"
  value       = aws_lb_listener.https.arn
}
