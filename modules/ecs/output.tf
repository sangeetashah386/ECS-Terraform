output "cluster_name" {
  value = aws_ecs_cluster.ecs-cluster.name
}

output "log_group_api" {
  value = aws_cloudwatch_log_group.HelloWorld
}
output "log_group_webapi" {
  value = aws_cloudwatch_log_group.HelloWorld2
}