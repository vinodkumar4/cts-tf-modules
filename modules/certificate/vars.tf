variable "domain_name" {
  description = "A domain name for which the certificate should be issued"
}

variable "zone_id" {
  description = "A zone id for which publich hosted zone to use for certificate validation"
}

variable "subject_alternative_names" {
  description = "An optional list of domains that should be in the issued certificate."
  type        = set(string)
  default     = []
}
