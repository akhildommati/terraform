variable "instances" {
  description = "Map of instance names to instance types"
  type        = map(string)
  default     = {
    mysql = "t3.small"
    backend = "t3.micro"
    frontend  = "t3.micro"
  }
}

variable "domain_name" {
  description = "The domain name for the Route53 record"
  type        = string
  default     = "akhildommati.fun"  # Replace with your actual domain name
}

variable "zone_id" {
  description = "Route53 Hosted Zone ID"
  type        = string
  default     = "Z05477731LS4UONYSEUMJ"  # Replace with your actual Hosted Zone ID
}