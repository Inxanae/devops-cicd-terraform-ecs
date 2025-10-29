resource "aws_ecs_cluster" "devops_cluster" {
  name = "devops-cluster"
}

output "cluster_name" {
  value = aws_ecs_cluster.devops_cluster.name
}
