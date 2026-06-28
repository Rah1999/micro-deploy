# ECS Security Group

resource "aws_security_group" "ecs_sg" {
  name        = "${var.project_name}-ecs-sg"
  description = "Security Group for ECS Fargate Tasks"
  vpc_id      = var.vpc_id

  # Inbound Rules
  ingress {
    description = "Allow HTTP traffic from ALB"

    from_port = 5000
    to_port   = 5000
    protocol  = "tcp"

    security_groups = [
      var.alb_security_group_id
    ]
  }

  # Outbound Rules
  egress {
    description = "Allow all outbound traffic"

    from_port = 0
    to_port   = 0
    protocol  = "-1"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  # Tags
  tags = {
    Name = "${var.project_name}-ecs-sg"
  }
}
