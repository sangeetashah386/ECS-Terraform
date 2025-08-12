variable "project_name" {}
variable "container_cpu" {}
variable "container_memory" {}
variable "vpc_id" {}
variable "subnet_ids" {
  type = list(string)
}
variable "security_group_id" {}
variable "execution_role_arn" {}
variable "task_role_arn" {}
variable "region" {}


variable "springboot-ecs_image" {}
variable "springboot-ecs2_image" {}

variable "HelloWorld_container_port" {}
variable "HelloWorld2_container_port" {}





