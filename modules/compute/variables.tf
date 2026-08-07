variable "project_name" {
  description = "Project name"
  type        = string
}

variable "public_subnet_id" {
  description = "Public subnet where the EC2 instance will be deployed"
  type        = string
}

variable "web_security_group_id" {
  description = "Security Group for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "key_name" {
  description = "EC2 Key Pair name"
  type        = string
}