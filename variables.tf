variable "instance_type" {
  description = "EC2 instance type"
  default     = "t2.micro"
}

variable "region" {
  description = "AWS region"
  default     = "eu-west-3"
}

variable "key_name" {
  description = "SSH key pair name (optional)"
  default     = ""
}