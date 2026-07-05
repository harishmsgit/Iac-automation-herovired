variable "aws_region" {
  description = "AWS region for the deployment"
  type        = string
  default     = "ap-south-1"
}

variable "aws_account_id" {
  description = "AWS account ID for the deployment"
  type        = string
  default     = "495013583028"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_owner" {
  description = "Owner ID for Ubuntu 20.04 LTS AMI"
  type        = string
  default     = "099720109477"
}

variable "ami_name_filter" {
  description = "AMI name filter for Ubuntu 20.04 LTS"
  type        = string
  default     = "ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"
}

variable "vpc_id" {
  description = "Optional VPC ID for the EC2 instance. If empty, Terraform uses the default VPC."
  type        = string
  default     = ""
}

variable "subnet_id" {
  description = "Optional subnet ID for the EC2 instance. If empty, Terraform uses the first subnet from the default VPC."
  type        = string
  default     = ""
}

variable "instance_name" {
  description = "Name tag for the EC2 instance"
  type        = string
  default     = "terraform-nginx-ubuntu"
}

variable "key_name" {
  description = "Optional EC2 key pair name for SSH access"
  type        = string
  default     = ""
}
