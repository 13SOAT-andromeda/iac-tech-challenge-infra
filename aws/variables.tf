variable "role_name" {
  description = "IAM role name for the EKS cluster"
  type        = string
  default     = "LabRole"
}

variable "repository_name" {
  description = "ECR repository name"
  type        = string
  default     = "tech-challenge-repo"
}

variable "bucket_name" {
  description = "The name of the S3 bucket for state and artifacts"
  type        = string
  default     = "tech-challenge-bucket-andromeda-aws-20260520"
}

variable "node_instance_types" {
  description = "EC2 instance types for the EKS node group"
  type        = list(string)
  default     = ["t3.medium"]
}

variable "internal_auth_token" {
  description = "Shared secret token for Service-to-Service (S2S) authentication"
  type        = string
  sensitive   = true
  default     = "secret-internal-token-change-me"
}
