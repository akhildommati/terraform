variable "ingress_ports" {
  description = "List of ingress ports to allow"
  type        = list(number)
  default     = [
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },

    {
      from_port   = 8080
      to_port     = 8080
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },

    {
      from_port   = 3306
      to_port     = 3306
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]

    },

    {
        from_port   = 80
         to_port     = 80
         protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}

variable "egress_ports" {
  description = "List of egress ports to allow"
  type        = list(number)
  default     = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}