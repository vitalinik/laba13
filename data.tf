data "aws_vpc" "main" {
  filter {
    name   = "tag:Name"
    values = ["cmtr-5bf61784-vpc"]
  }
}

data "aws_subnets" "public" {
  filter {
    name   = "tag:Name"
    values = ["cmtr-5bf61784-public-subnet*"]
  }
}

data "aws_security_group" "http" {
  name = "cmtr-5bf61784-sg-http"
}

data "aws_security_group" "lb" {
  name = "cmtr-5bf61784-sg-lb"
}