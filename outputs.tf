output "asg_name" {
  description = "Nombre del Auto Scaling Group."
  value       = aws_autoscaling_group.app.name
}

output "asg_arn" {
  description = "ARN del Auto Scaling Group."
  value       = aws_autoscaling_group.app.arn
}

output "launch_template_id" {
  description = "ID del Launch Template."
  value       = aws_launch_template.app.id
}

output "launch_template_latest_version" {
  description = "Ultima version del Launch Template."
  value       = aws_launch_template.app.latest_version
}

output "app_sg_id" {
  description = "ID del Security Group de la aplicacion."
  value       = aws_security_group.app.id
}
