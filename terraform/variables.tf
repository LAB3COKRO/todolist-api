variable "aws_region" {
  description = "AWS region deployment."
  type        = string
  default     = "ap-southeast-1"
}

variable "project_name" {
  description = "Prefix nama resource."
  type        = string
  default     = "todo-api"
}

variable "vpc_cidr" {
  description = "CIDR utama VPC."
  type        = string
  default     = "10.10.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "2 CIDR untuk subnet public (EC2)."
  type        = list(string)
  default     = ["10.10.1.0/24", "10.10.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "2 CIDR untuk subnet private (RDS)."
  type        = list(string)
  default     = ["10.10.11.0/24", "10.10.12.0/24"]
}

variable "allowed_ingress_cidr" {
  description = "Akses inbound ke EC2 (SSH + app)."
  type        = string
  default     = "0.0.0.0/0"
}

variable "ec2_instance_type" {
  description = "Tipe EC2."
  type        = string
  default     = "t3.micro"
}

variable "ec2_key_name" {
  description = "Nama key pair SSH EC2 (opsional)."
  type        = string
  default     = null
}

variable "app_port" {
  description = "Port aplikasi FastAPI di EC2."
  type        = number
  default     = 8000
}

variable "db_name" {
  description = "Nama database MySQL."
  type        = string
  default     = "todolist"
}

variable "db_username" {
  description = "Username RDS."
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Password RDS."
  type        = string
  sensitive   = true
}

variable "db_instance_class" {
  description = "Kelas instance RDS."
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "Storage awal RDS (GB)."
  type        = number
  default     = 20
}
