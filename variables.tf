variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name used for tagging and naming resources"
  type        = string
  default     = "terraform-portfolio"
}
variable "my_ip" {
  description = "Your public IP address for SSH access"
  type        = string
}