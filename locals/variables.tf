variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "project" {
  description = "Project name for tagging"
  type        = string
  default     = "expense"
}

variable "component" {
  description = "Component name for tagging"
  type        = string
  default     = "backend"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}


# variable "name" {
#   description = "Name tag for the EC2 instance"
#   type        = string
#   default     = "${var.project}-${var.component}-${var.environment}"
# }