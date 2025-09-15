output "launch_template_id" {
  description = "ID del Launch Template"
  value       = aws_launch_template.app.id
}

output "frontend_asg_id" {
  description = "ID del Auto Scaling Group de Frontend"
  value       = aws_autoscaling_group.frontend.id
}

output "backoffice_asg_id" {
  description = "ID del Auto Scaling Group de Backoffice"
  value       = aws_autoscaling_group.backoffice.id
}

output "webapi_asg_id" {
  description = "ID del Auto Scaling Group de WebAPI"
  value       = aws_autoscaling_group.webapi.id
}

output "gameapi_asg_id" {
  description = "ID del Auto Scaling Group de GameAPI"
  value       = aws_autoscaling_group.gameapi.id
}

output "frontend_asg_name" {
  description = "Nombre del Auto Scaling Group de Frontend"
  value       = aws_autoscaling_group.frontend.name
}

output "frontend_asg_arn" {
  description = "ARN del Auto Scaling Group de Frontend"
  value       = aws_autoscaling_group.frontend.arn
}