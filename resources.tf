resource "aws_instance" "MyFirstInstance" {
    count = 3
    ami = lookup(var.AMIS, var.AWS_REGION)
    instance_type = "t3.micro"
    security_groups = var.Security_Group
    tags = {
        Name = "demoinstance-${count.index}"
    }
}

