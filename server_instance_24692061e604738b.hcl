resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1d0"  # Ubuntu Server 20.04 LTS (ap-northeast-1)
  instance_type = "t3.micro"
  
  tags = {
    Name = "web-server"
    Environment = "development"
  }
  
  vpc_security_group_ids = ["sg-12345678"]
  key_name               = "my-key-pair"
  
  user_data = <<-EOF
              #!/bin/bash
              apt-get update
              apt-get install -y nginx
              systemctl start nginx
              EOF
}
