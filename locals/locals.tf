locals {
    ami_id = data.aws_ami.joindevops.id
    default_vpc_id = data.aws_vpc.default.id
    instance_type = "t3.micro"
    name = "${var.project}-${var.environment}-${var.component}"
    }