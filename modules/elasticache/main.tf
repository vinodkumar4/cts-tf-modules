/**
 * Module for creating an external cache. Will create Elasticache (Memcache or Redis) with supporting infrastructure and a domain name.
 */
data "aws_route53_zone" "current" {
  name         = "${var.domain_name}."
  private_zone = var.private_zone
}

data "aws_subnet" "subnets" {
  for_each = toset(var.subnet_ids)
  id       = each.value
}

resource "aws_elasticache_subnet_group" "subnet" {
  name       = var.cluster_id
  subnet_ids = var.subnet_ids
}

resource "aws_security_group" "security_group" {
  description = "Allow all inbound and outbound traffic from"
  vpc_id      = element([for s in data.aws_subnet.subnets : s.vpc_id], 0)
  name_prefix = var.cluster_id

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [for s in data.aws_subnet.subnets : s.cidr_block]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_elasticache_cluster" "cluster" {
  cluster_id = var.cluster_id

  engine          = var.engine
  num_cache_nodes = var.num_cache_nodes
  node_type       = var.node_type

  apply_immediately = var.apply_immediately

  parameter_group_name = var.parameter_group_name
  port                 = var.port

  security_group_ids = [aws_security_group.security_group.id]
  subnet_group_name  = aws_elasticache_subnet_group.subnet.name
}


resource "aws_route53_record" "memcached" {
  zone_id         = data.aws_route53_zone.current.zone_id
  name            = "${var.cluster_id}.${var.domain_name}"
  type            = "CNAME"
  ttl             = "300"
  allow_overwrite = true
  records         = [aws_elasticache_cluster.cluster.cluster_address]
}
