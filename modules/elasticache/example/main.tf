terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
    random = {
      source = "hashicorp/random"
    }
  }
  required_version = ">= 1.15"
}

provider "aws" {
  profile = ""
  region  = "eu-west-1"

  default_tags {
    tags = {
      team       = "example"
      service    = "ringme"
      managed_by = "terraform"
    }
  }
}

resource "random_pet" "name" {
}

module "cloudformation" {
  source = "../../networking/cloudformation"
}

module "memcached" {
  source = "../"

  cluster_id = random_pet.name.id
  engine     = "memcached"

  domain_name = ""

  subnet_ids           = module.cloudformation.private_subnets
  security_group_allow = ["", ""]

  apply_immediately = true
}

output "cluster" {
  value = module.memcached.cluster
}

output "cluster_id" {
  value = module.memcached.cluster_id
}

output "configuration_endpoint" {
  value = module.memcached.configuration_endpoint
}

output "cluster_address" {
  value = module.memcached.cluster_address
}

output "fqdn" {
  value = module.memcached.fqdn
}