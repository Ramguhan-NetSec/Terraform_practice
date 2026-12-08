resource "aws_instance" "MyFirstInstance" {
    count = 3
    ami = "ami-08e03b36885006906" 
    instance_type = "t3.micro"
    
    tags = {
        Name = "demoinstance-${count.index}"
    }
}

