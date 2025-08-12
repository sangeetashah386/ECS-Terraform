# variables.tf
variable "project_name" {
  default = "ECS-with-IaC"
}

variable "container_cpu" {
  default = 256
}

variable "container_memory" {
  default = 512
}

variable "HelloWorld_container_port" {
  default = 80
}
variable "HelloWorld2_container_port" {
  default = 4200
}

variable "region" {
  default = "us-east-2"
}
variable "springboot-ecs_image" {}
variable "springboot-ecs2_image" {}

/**
variable "db_password" {
  description = "MySQL password"
  type        = string
  sensitive   = true
}
**/

