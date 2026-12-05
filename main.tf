
data "aws_ami" "amz_linux" {
  most_recent = true
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-bionic-18.04-amd64-server-*"]
  }
  owners = ["099720109477"]
}



resource "aws_instance" "wb" {
  ami                    = data.aws_ami.amz_linux.id
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.public-subnet.id
  vpc_security_group_ids = [aws_security_group.securtiy_group.id]
  tags = {
    Name = "Ec2-CW-Event-Terminate-${random_string.random.result}"
  }
}




