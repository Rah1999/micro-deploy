############################################
# General Configuration
############################################

variable "project_name" {
  description = "Project name used to name AWS resources"
  type        = string
}

variable "region" {
  description = "AWS Region"
  type        = string
}

############################################
# Existing Infrastructure
############################################

variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
}

variable "private_subnet_ids" {
  description = "List of existing private subnet IDs"
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "Existing Application Load Balancer Security Group ID"
  type        = string
}

variable "target_group_arn" {
  description = "Existing Application Load Balancer Target Group ARN"
  type        = string
}

############################################
# Container Configuration
############################################

variable "image_uri" {
  description = "Docker image URI in Amazon ECR"
  type        = string
}
