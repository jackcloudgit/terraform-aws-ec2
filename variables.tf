variable "name_prefix" {
  description = "Prefix used for naming AWS resources."
  type        = string
  default     = "demo"
}

variable "region" {
  description = "AWS region where the instance and networking are created."
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type. Use a free-tier eligible type where applicable."
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "Optional AMI ID. Leave null to use the latest Amazon Linux 2023 x86_64 AMI."
  type        = string
  default     = null
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR block for the public subnet."
  type        = string
  default     = "10.10.1.0/24"
}

variable "tags" {
  description = "Additional tags applied to created resources."
  type        = map(string)
  default     = {}
}
