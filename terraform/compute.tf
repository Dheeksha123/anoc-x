resource "aws_key_pair" "anocx_key" {
  key_name   = "anocx-key"
  public_key = file("~/.ssh/id_ed25519.pub")
}

resource "aws_instance" "anocx_node1" {
  ami                    = "ami-0a9723306502e2558"
  instance_type          = "t2.micro"

  subnet_id              = aws_subnet.anocx_public_subnet.id
  vpc_security_group_ids = [aws_security_group.anocx_server_sg.id]

  key_name = aws_key_pair.anocx_key.key_name

  tags = {
    Name = "anocx-node1"
  }
}
