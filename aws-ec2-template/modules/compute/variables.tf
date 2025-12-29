variable "subnet_id" {
  type        = string
  description = "Subnet where EC2 will be launched"
}

variable "security_group_id" {
  type        = string
  description = "Security group for EC2"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
}

variable "instance_count" {
  type        = number
  description = "Number of EC2 instances"
}

variable "key_name" {
  type        = string
  description = "SSH key name"
}

