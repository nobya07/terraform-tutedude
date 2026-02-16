provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "docker_ec2" {
  ami           = "ami-019715e0d74f695be"
  instance_type = "t2.micro"
  key_name      = "course-gajendra"

  vpc_security_group_ids = ["sg-0d1566d3c3e880b33"]

  user_data = file("userdata.sh")

  tags = {
    Name = "terraform-Docker-App"
  }
}
