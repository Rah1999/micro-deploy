############################################
# ECS Cluster
############################################

output "ecs_cluster_name" {
  description = "Name of the ECS Cluster"
  value       = aws_ecs_cluster.cluster.name
}

############################################
# ECS Service
############################################

output "ecs_service_name" {
  description = "Name of the ECS Service"
  value       = aws_ecs_service.service.name
}

############################################
# ECS Task Definition
############################################

output "ecs_task_definition_arn" {
  description = "ARN of the ECS Task Definition"
  value       = aws_ecs_task_definition.task.arn
}

############################################
# ECS Security Group
############################################

output "ecs_security_group_id" {
  description = "Security Group ID of the ECS Service"
  value       = aws_security_group.ecs_sg.id
}

############################################
# IAM Execution Role
############################################

output "ecs_execution_role_arn" {
  description = "ARN of the ECS Task Execution Role"
  value       = aws_iam_role.ecs_execution_role.arn
}

############################################
# CloudWatch Log Group
############################################

output "cloudwatch_log_group_name" {
  description = "CloudWatch Log Group Name"
  value       = aws_cloudwatch_log_group.ecs_logs.name
}
