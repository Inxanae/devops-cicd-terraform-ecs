# ============================================
# ECS Service to run the app using default VPC
# ============================================

resource "aws_ecs_service" "app_service" {
  name = "devops-app-service-v2"
  cluster         = aws_ecs_cluster.devops_cluster.id
  task_definition = aws_ecs_task_definition.app_task.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets          = data.aws_subnets.default.ids
    assign_public_ip = true
    security_groups  = [aws_security_group.ecs_sg.id]
  }

  depends_on = [
    aws_ecs_cluster.devops_cluster,
    aws_ecs_task_definition.app_task
  ]
}

# ============================================
# Security Group for ECS Service
# ============================================

resource "aws_security_group" "ecs_sg" {
  name        = "ecs-service-sg"
  description = "Allow inbound HTTP traffic to ECS service"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# ============================================
# Outputs
# ============================================

output "ecs_service_name" {
  description = "Name of the ECS Service"
  value       = aws_ecs_service.app_service.name
}

output "ecs_service_security_group_id" {
  description = "Security Group ID for ECS service"
  value       = aws_security_group.ecs_sg.id
}
