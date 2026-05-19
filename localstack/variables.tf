variable "repository_name" {
  description = "ECR repository name"
  type        = string
  default     = "tech-challenge-repo"
}

variable "bucket_name" {
  description = "The name of the S3 bucket for state and artifacts"
  type        = string
  default     = "tech-challenge-bucket-andromeda-local"
}

variable "image_tag" {
  description = "The tag of the image to deploy"
  type        = string
  default     = "latest"
}

variable "db_name" {
  type    = string
  default = "garagedb"
}

variable "db_user" {
  type    = string
  default = "postgres"
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "db_port" {
  type    = string
  default = "5432"
}

variable "jwt_secret" {
  type      = string
  sensitive = true
}

