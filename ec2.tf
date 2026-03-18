provider "aws" {
    region = "us-east-1"
}

resource "aws_instance" "my_instance" {
    ami = "ami-0b6c6ebed2801a5cb"
    instance_type = "t3.micro"
    key_name = "virginia-kp"
    vpc_security_group_ids = ["sg-00e988237a8667223"]
    tags = {
        Name = "my_instance"
        env = "dev"
    }
}