output "cluster" {
  value = aws_elasticache_cluster.cluster
}

output "cluster_id" {
  value = aws_elasticache_cluster.cluster.cluster_id
}

output "configuration_endpoint" {
  value = aws_elasticache_cluster.cluster.configuration_endpoint
}

output "cluster_address" {
  value = aws_elasticache_cluster.cluster.cluster_address
}

output "fqdn" {
  value = aws_route53_record.memcached.fqdn
}

output "connection_string" {
  value = "${aws_route53_record.memcached.fqdn}:${var.port}"
}
