resource "aws_vpc" "terraform_vpc" {

  cidr_block = "10.0.0.0/16"

  tags = {
    Name        = "terraform-vpc-lab"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }

}

resource "aws_subnet" "public_subnet" {

  vpc_id = aws_vpc.terraform_vpc.id

  cidr_block = "10.0.1.0/24"

  availability_zone = "us-east-1a"

  map_public_ip_on_launch = true

  tags = {
    Name        = "terraform-public-subnet"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }

}

resource "aws_internet_gateway" "igw" {

  vpc_id = aws_vpc.terraform_vpc.id

  tags = {
    Name        = "terraform-igw"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }

}
resource "aws_route_table" "public_route_table" {

  vpc_id = aws_vpc.terraform_vpc.id

  route {

    cidr_block = "0.0.0.0/0"

    gateway_id = aws_internet_gateway.igw.id

  }

  tags = {
    Name        = "terraform-public-route-table"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }

}
resource "aws_route_table_association" "public_subnet_association" {

  subnet_id = aws_subnet.public_subnet.id

  route_table_id = aws_route_table.public_route_table.id

}
resource "aws_security_group" "ec2_sg" {

  name        = "terraform-ec2-sg"
  description = "Security Group for EC2"
  vpc_id      = aws_vpc.terraform_vpc.id

  ingress {

    description = "SSH"

    from_port = 22

    to_port = 22

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }

  ingress {

    description = "HTTP"

    from_port = 80

    to_port = 80

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }

  egress {

    from_port = 0

    to_port = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }

  tags = {
    Name        = "terraform-ec2-sg"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }

}
resource "aws_instance" "terraform_ec2" {

  ami           = "ami-0c02fb55956c7d316"

  instance_type = "t3.micro"

  subnet_id = aws_subnet.public_subnet.id

  vpc_security_group_ids = [
    aws_security_group.ec2_sg.id
  ]

  associate_public_ip_address = true

  tags = {
    Name        = "terraform-ec2"
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }

}