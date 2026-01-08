variable "ami_id" {
  description = "This is RHEL9 AMI ID in us-east-1"
  type        = string
  default     = "ami-09c813fb71547fc4f"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}
variable "instance_type" {
  description = "Type of EC2 instance"
  type        = string
  default     = "t3.micro"
}

variable "ec2_tags" {
  description = "Tags to be applied to EC2 instances"
  type        = map(string)
  default = {
    Project = "expense"
    Component = "backend"
    Environment = "production"
    Name = "expense-backend-dev"
  }
}

variable "from_port" {
  description = "Starting port for security group ingress rule"
  type        = number
  default     = 22
}

variable "to_port" {
  description = "Ending port for security group ingress rule"
  type        = number
  default     = 22
}

variable "cidr_blocks" {
  description = "CIDR blocks for security group ingress rule"
  type        = list(string)
  default     = ["0.0.0.0/0"]   
}

variable "sg_tags" {
  description = "Tags to be applied to Security Group"
  type        = map(string)
  default = {
    Project = "expense"
    Component = "backend"
    Environment = "production"
    Name = "expense-backend-sg-dev"
  }
}

# 1.command line ---> -var "var-name=value"
# 2.terraform.tfvars file
# 3.env var
# 4.default
# 5.user input