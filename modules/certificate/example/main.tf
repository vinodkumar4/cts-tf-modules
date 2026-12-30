provider "aws" {
  profile = ""
  region  = "us-east-1"

  default_tags {
    tags = {
      team       = "example"
      service    = "ringme"
      managed_by = "terraform"
    }
  }
}

locals {
  domain_name             = ""
  alternative_domain_name = ""
  root_domain_name        = ""
}

data "aws_route53_zone" "root" {
  name         = local.root_domain_name
  private_zone = false
}

module "cert" {
  source = "./.."

  domain_name = local.domain_name
  # subject_alternative_names = [local.alternative_domain_name]

  zone_id = data.aws_route53_zone.root.id
}
