resource "aws_vpc" "lab" {
  cidr_block           = "10.40.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags                 = { Name = "lab06-vpc" }
}
resource "aws_internet_gateway" "lab" {
  vpc_id = aws_vpc.lab.id
  tags   = { Name = "lab06-igw" }
}
data "aws_availability_zones" "available" {
  state = "available"
  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.lab.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.lab.id
  }
  tags = { Name = "lab06-public" }
}
resource "aws_subnet" "public" {
  count             = 1
  vpc_id            = aws_vpc.lab.id
  availability_zone = data.aws_availability_zones.available.names[count.index]
  cidr_block        = cidrsubnet(aws_vpc.lab.cidr_block, 8, count.index)
  tags              = { Name = "lab06-public-${count.index + 1}" }
}
resource "aws_route_table_association" "public" {
  count          = 1
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.public[count.index].id
}

resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.lab.id
  availability_zone = aws_subnet.public[0].availability_zone
  cidr_block        = "10.40.1.0/24"
  tags              = { Name = "lab06-private-1" }
}
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.lab.id
  tags   = { Name = "lab06-private" }
}
resource "aws_route_table_association" "private" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private.id
}
output "vpc_id" {
  value = aws_vpc.lab.id
}
output "public_route_table" {
  value = aws_route_table.public.id
}
output "private_route_table" {
  value = aws_route_table.private.id
}
