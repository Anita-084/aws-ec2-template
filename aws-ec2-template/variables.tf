# ---------- Provider ----------
variable "region" {
  type        = string
  description = "AWS region"
  default     = "us-east-1"
}

# ---------- Network ----------
variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR block"
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  type        = string
  description = "Subnet CIDR block"
  default     = "10.0.1.0/24"
}

# ---------- Compute ----------
variable "instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t3.micro"
}

variable "instance_count" {
  type        = number
  description = "Number of EC2 instances"
  default     = 1
}

variable "ssh_key_name" {
  type        = string
  description = "Existing AWS EC2 key pair name"
}
