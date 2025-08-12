/**
#If Cloud Map is used instead of Netflix Eureka service for service discovery
resource "aws_service_discovery_private_dns_namespace" "ecs" {
  name        = "ecs.local"
  vpc         = var.vpc_id
  description = "Private DNS namespace for ECS services"
}

resource "aws_service_discovery_service" "api" {
  name = "api"
  dns_config {
    namespace_id = aws_service_discovery_private_dns_namespace.ecs.id
    dns_records {
      type = "A"
      ttl  = 10
    }
    routing_policy = "MULTIVALUE"
  }

  health_check_custom_config {
    failure_threshold = 1
  }
}
**/

resource "aws_ecs_cluster" "ecs-cluster" {
  name = "${var.project_name}-Cluster"
}


### cloudwatch log groups
resource "aws_cloudwatch_log_group" "HelloWorld" {
  name              = "/ecs/helloWorld"
  retention_in_days = 30
}
resource "aws_cloudwatch_log_group" "HelloWorld2" {
  name              = "/ecs/helloWorld2"
  retention_in_days = 30
}

#####Task definitions
#HelloWorld
resource "aws_ecs_task_definition" "HelloWorldTask" {
  family                   = "${var.project_name}-HelloWorld-Task"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = var.container_cpu
  memory                   = var.container_memory
  execution_role_arn       = var.execution_role_arn
  task_role_arn            = var.task_role_arn

  container_definitions = jsonencode([{
    name      = "HelloWorld"
    image     = var.springboot-ecs_image
    essential = true
    portMappings = [{
      containerPort = var.HelloWorld_container_port
      hostPort      = var.HelloWorld_container_port
      protocol      = "tcp"
    }],
    cpu    = var.container_cpu
    memory = var.container_memory
    logConfiguration = {
      logDriver = "awslogs"
      options = {
        awslogs-group         = aws_cloudwatch_log_group.HelloWorld.name
        awslogs-region        = var.region
        awslogs-stream-prefix = "ecs"
      }
    }
  }])
}

#HelloWorld2
resource "aws_ecs_task_definition" "HelloWorld2Task" {
  family                   = "${var.project_name}-HelloWorld2-Task"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = var.container_cpu
  memory                   = var.container_memory
  execution_role_arn       = var.execution_role_arn
  task_role_arn            = var.task_role_arn

  container_definitions = jsonencode([{
    name      = "client"
    image     = var.springboot-ecs2_image
    essential = true
    portMappings = [{
      containerPort = var.HelloWorld2_container_port
      hostPort      = var.HelloWorld2_container_port
      protocol      = "tcp"
    }],
    cpu    = var.container_cpu
    memory = var.container_memory
    logConfiguration = {
      logDriver = "awslogs"
      options = {
        awslogs-group         = aws_cloudwatch_log_group.HelloWorld2.name
        awslogs-region        = var.region
        awslogs-stream-prefix = "ecs"
      }
    }
  }])
}

#### Services


resource "aws_ecs_service" "HelloWorldService" {
  name            = "${var.project_name}-Service-client"
  cluster         = aws_ecs_cluster.ecs-cluster.id
  task_definition = aws_ecs_task_definition.HelloWorldTask.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets          = var.subnet_ids
    security_groups  = [var.security_group_id]
    assign_public_ip = true
  }

  # Used when Cloud map is used
  #service_registries {
  # registry_arn = aws_service_discovery_service.client.arn
  #}
}

resource "aws_ecs_service" "HelloWorld2Service" {
  name            = "${var.project_name}-Service2-client"
  cluster         = aws_ecs_cluster.ecs-cluster.id
  task_definition = aws_ecs_task_definition.HelloWorld2Task.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets          = var.subnet_ids
    security_groups  = [var.security_group_id]
    assign_public_ip = true
  }

  # Used when Cloud map is used
  #service_registries {
  # registry_arn = aws_service_discovery_service.client.arn
  #}
}


