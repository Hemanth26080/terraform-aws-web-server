provider "aws" {
  region = var.region
}

# Security Group (firewall rules)
resource "aws_security_group" "web_sg" {
  name        = "web-sg"
  description = "Allow HTTP and SSH"

  # Allow SSH (port 22) from YOUR IP only (more secure!)
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["86.252.146.169/32"]  # ← Replace with your real IP!
  }

  # Allow web traffic (port 80) from anywhere
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow all outgoing traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Inside the aws_instance resource
resource "aws_instance" "web_server" {
  ami           = "ami-0960d166ab83fd695"
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name      = var.key_name

  user_data = <<-EOF
    #!/bin/bash
    apt update -y
    apt install -y apache2
    systemctl enable apache2
    systemctl start apache2
    echo "<html><h1>🌐 Web Server via Terraform</h1><p>This server was built with Terraform!</p></html>" > /var/www/html/index.html
  EOF

  tags = {
    Name = "Terraform-Web-Server"
  }
}
