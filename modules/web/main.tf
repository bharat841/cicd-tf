resource "aws_key_pair" "deployer" {
  key_name   = var.key_name
  public_key = file("/home/sameerthakur/CICDTF/key-pair/sam.pub")  # Update path if needed
}

resource "aws_instance" "web" {
  ami                         = "ami-0c02fb55956c7d316" # Amazon Linux 2 for us-east-1
  instance_type               = "t2.micro"
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  key_name                    = var.key_name
  associate_public_ip_address = true

  tags = {
    Name = "web-instance"
  }
}
