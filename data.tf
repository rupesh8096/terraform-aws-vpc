data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_vpc" "default" {
  default = true
}

data "aws_route_table" "main" {
  vpc_id = data.aws_vpc.default.id # Replace with your VPC ID reference or data source

  filter {
    name   = "association.main"
    values = ["true"]
  }
}
