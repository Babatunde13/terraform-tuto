variable "ami" {
  description = "Amazon machine image for EC2 instance"
  type        = string
  default     = "ami-0e03102b0efc3c675"
  sensitive   = true
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
  sensitive   = true
}

variable "instance_name" {
  description = "EC2 instance name"
  type        = string
  default     = "default"
  sensitive   = true
}

# variable "db_name" {
#     description = "Database name for db"
#     type = string
#     default = "postgres"
#     sensitive = true
# }

# variable "db_user" {
#     description = "Database user for db"
#     type = string
#     sensitive = true
# }

# variable "db_password" {
#     description = "Database password for db"
#     type = string
#     sensitive = true
# }

variable "db" {
  description = "DB configuration set"
  type = object({
    name     = string
    user     = string
    password = string
    engine   = string
  })
  sensitive = true
}

variable "db_exists" {
  default     = "false"
  description = "If the DB previously exist"
  type        = string
}