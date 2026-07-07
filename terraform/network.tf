resource "aws_vpc" "anocx_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "anocx-vpc"
  }
}

resource "aws_subnet" "anocx_public_subnet" {
  vpc_id                  = aws_vpc.anocx_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "anocx-public-subnet"
  }
}

resource "aws_internet_gateway" "anocx_igw" {
  vpc_id = aws_vpc.anocx_vpc.id

  tags = {
    Name = "anocx-igw"
  }
}

resource "aws_route_table" "anocx_public_rt" {
  vpc_id = aws_vpc.anocx_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.anocx_igw.id
  }

  tags = {
    Name = "anocx-public-rt"
  }
}

resource "aws_route_table_association" "anocx_public_assoc" {
  subnet_id      = aws_subnet.anocx_public_subnet.id
  route_table_id = aws_route_table.anocx_public_rt.id
}
