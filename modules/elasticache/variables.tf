# Mandatory variables
variable "cluster_id" {
  description = "Group identifier. ElastiCache converts this name to lowercase"
  type        = string
}

variable "domain_name" {
  description = "Top level domain to use. cluster_id will be used as subdomain."
  type        = string
}

variable "engine" {
  description = "Engine type"
  type        = string

  validation {
    condition     = var.engine == "memcached" || var.engine == "redis"
    error_message = "Invalid Elasticache engine! Must be 'memcached' or 'redis'."
  }
}

variable "subnet_ids" {
  description = "What subnet(s) the cache should be in."
  type        = list(string)
}

variable "security_group_allow" {
  description = "One or more VPC security groups associated with the cache cluster"
  type        = list(string)
}

# Optional
variable "node_type" {
  description = "Elasticache Node Type: https://docs.aws.amazon.com/AmazonElastiCache/latest/red-ug/CacheNodes.SupportedTypes.html"
  default     = "cache.t3.micro"
}

variable "num_cache_nodes" {
  description = "The initial number of cache nodes that the cache cluster will have. For Redis, this value must be 1. For Memcache, this value must be between 1 and 20."
  default     = 1

  validation {
    condition     = var.num_cache_nodes >= 1 && var.num_cache_nodes <= 20
    error_message = "Initial number of cache nodes is invalid."
  }
}

variable "apply_immediately" {
  description = "Specifies whether any database modifications are applied immediately, or during the next maintenance window."
  default     = false
}

variable "port" {
  description = "The port number on which each of the cache nodes will accept connections."
  default     = 11211
}

variable "parameter_group_name" {
  description = "Name of the parameter group to associate with this cache cluster"
  default     = "default.memcached1.5"
}

variable "private_zone" {
  description = "Is the hosted zone private"
  default     = true
}