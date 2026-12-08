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
