locals {
  name_prefix = "vpc-flow-logs-"
}

variable "vpc_id" {
  description = "VPC ID"
}

variable "traffic_type" {
  description = "Type of traffic to capture. Valid values: ACCEPT, REJECT, ALL"
  default     = "ALL"

  validation {
    condition     = contains(["ACCEPT", "REJECT", "ALL"], var.traffic_type)
    error_message = "Argument \"traffic_type\" must be either \"ACCEPT\", \"REJECT\" or \"ALL\"."
  }
}