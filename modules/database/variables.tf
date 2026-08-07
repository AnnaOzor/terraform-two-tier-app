variable "project_name" {
  description = "Project name"
  type        = string
}

variable "private_subnet_1_id" {
  description = "Private Subnet 1"
  type        = string
}

variable "private_subnet_2_id" {
  description = "Private Subnet 2"
  type        = string
}

variable "database_security_group_id" {
  description = "Database Security Group ID"
  type        = string
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
}

variable "allocated_storage" {
  description = "Allocated database storage (GB)"
  type        = number
}

variable "db_name" {
  description = "Database name"
  type        = string
}

variable "db_username" {
  description = "Database administrator username"
  type        = string
}

variable "db_password" {
  description = "Database administrator password"
  type        = string
  sensitive   = true
}