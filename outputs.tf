output "public_ip" {
  value = aws_instance.web_server.public_ip
}

output "public_dns" {
  value = aws_instance.web_server.public_dns
}

output "ssh_command" {
  value = "ssh -i <your-key.pem> ubuntu@${aws_instance.web_server.public_ip}"
  sensitive = true
}
output "visit_site" {
  value = "http://${aws_instance.web_server.public_ip}"
}