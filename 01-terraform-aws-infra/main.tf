provider "aws" {
  region = var.region
}

# vpc
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "project1"
  }

}

# subnet
resource "aws_subnet" "sbnt" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

}

# ig

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
}
# route table
resource "aws_route_table" "rt" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}



# route table association
resource "aws_route_table_association" "rtas" {
  route_table_id = aws_route_table.rt.id
  subnet_id      = aws_subnet.sbnt.id
}
# sg 
resource "aws_security_group" "sg" {
  name   = "my-projectsg1"
  vpc_id = aws_vpc.main.id
  ingress {
    description = "ssh"
    to_port     = 22
    from_port   = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }
  ingress {
    description = "app"
    to_port     = 3000
    from_port   = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    description = "out"
    to_port     = 0
    from_port   = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
# ec2
resource "aws_instance" "ec2" {
  subnet_id              = aws_subnet.sbnt.id
  vpc_security_group_ids = [aws_security_group.sg.id]


  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name
  user_data     = <<-EOF
    #!/bin/bash
    apt update -y
    apt install -y docker.io
    systemctl enable --now docker
    usermod -aG docker ubuntu
    docker run -d -p 3000:3000 --name myapp sunny19k98/myapp22sep:latest
  EOF

  tags = { Name = "project1-ec2" }

}


# bucket name
resource "aws_s3_bucket" "bucketname" {
  bucket = var.bucket_name
}