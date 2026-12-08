variable "AWS_ACCESS_KEY" {}
variable "AWS_SECRET_KEY" {}
variable "AWS_REGION" {
    default = "eu-north-1"
}

variable "Security_Group" {
    type = list(string)
    default = ["sg-24075", "sg-56077", "sg-79006"]
}

variable "AMIS" {
    type = map(string)
    default = {
        eu-north-1 = "ami-0001537deac7c909b"
        us-east-1 = "ami-09b36b21bdba133c7"
    }
}

variable "PATH_TO_PUBLIC_KEY" {
  default = "levelup_key"
}

variable "PATH_TO_PRIVATE_KEY" {
    default = "levelup_key.pub"
}

variable "INSTANCE_USERNAME" {
    default = "ubuntu"
}