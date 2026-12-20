
# 1. ECS Cluster
resource "aws_ecs_cluster" "main" {
  name = "enterprise-web-cluster"

  tags = {
    Name        = "enterprise-web-cluster"
    Environment = "prototype"
    Project     = "aws-enterprise-web-platform"
  }
}

# 2. ECS Task Definition
resource "aws_ecs_task_definition" "application" {
  family                   = "enterprise-web-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"

  cpu    = "256"
  memory = "512"

  execution_role_arn = aws_iam_role.ecs_execution.arn

  runtime_platform {
    operating_system_family = "LINUX"
    cpu_architecture        = "ARM64"
  }

  container_definitions = jsonencode([
    {
      name      = "enterprise-web-app"
      image     = "${aws_ecr_repository.application.repository_url}:v2"
      essential = true

      portMappings = [
        {
          containerPort = 8080
          protocol      = "tcp"
        }
      ]

      environment = [
        {
          name  = "SPRING_DATASOURCE_URL"
          value = "jdbc:postgresql://${aws_db_instance.main.address}:5432/enterprise_web_platform"
        },
        {
          name  = "SPRING_DATASOURCE_USERNAME"
          value = "appadmin"
        },
        {
          name  = "SPRING_DATASOURCE_PASSWORD"
          value = var.db_password
        }
      ]

      logConfiguration = {
        logDriver = "awslogs"

        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.ecs.name
          "awslogs-region"        = "ap-south-1"
          "awslogs-stream-prefix" = "ecs"
        }
      }
    }
  ])

  tags = {
    Name        = "enterprise-web-task"
    Environment = "prototype"
    Project     = "aws-enterprise-web-platform"
  }
}

# 3. ECS Fargate Service
resource "aws_ecs_service" "application" {
  name            = "enterprise-web-service"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.application.arn
  desired_count   = var.ecs_desired_count
  launch_type     = "FARGATE"

  health_check_grace_period_seconds = 60

  network_configuration {
    subnets          = aws_subnet.public[*].id
    security_groups  = [aws_security_group.ecs.id]
    assign_public_ip = true
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.application.arn
    container_name   = "enterprise-web-app"
    container_port   = 8080
  }

  depends_on = [
    aws_lb_listener.http
  ]

  tags = {
    Name        = "enterprise-web-service"
    Environment = "prototype"
    Project     = "aws-enterprise-web-platform"
  }
}
