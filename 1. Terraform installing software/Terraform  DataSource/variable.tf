variable "AWS_ACCESS_KEY" {}
variable "AWS_SECRET_KEY" {}
variable "AWS_REGION" {
    default = "eu-north-1"
}

variable "AMIS" {
    type = map(string)
    default = {
        eu-north-1 = "ami-0001537deac7c909b"
        us-east-1 = "ami-09b36b21bdba133c7"
    }
}