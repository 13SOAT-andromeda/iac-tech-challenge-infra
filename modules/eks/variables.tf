variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the cluster will be deployed"
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs for the cluster"
  type        = list(string)
}

variable "role_arn" {
  description = "IAM role ARN for the EKS cluster"
  type        = string
  default     = "arn:aws:iam::716486244474:role/LabRole"
}

variable "role_name" {
  description = "IAM role name for the EKS cluster (used for policy attachments)"
  type        = string
  default     = "LabRole"
}

variable "create_policy_attachment" {
  description = "Whether to create the IAM policy attachment for ECR"
  type        = bool
  default     = true
}

variable "repository_url" {
  description = "The URL of the ECR repository"
  type        = string
  default     = ""
}

variable "instance_types" {
  description = "EC2 instance types for the EKS node group"
  type        = list(string)
  default     = ["t3.medium"]
}
