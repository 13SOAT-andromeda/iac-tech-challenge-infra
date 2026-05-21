variable "bucket_name" {
  description = "The name of the S3 bucket to create."
  type        = string
}

variable "tags" {
  description = "A mapping of tags to assign to the bucket"
  type        = map(string)
  default     = {}
}

variable "lambda_role_arn" {
  description = "The ARN of the Lambda role that needs access to the bucket"
  type        = string
  default     = ""
}


variable "lambda_role_arn" {
  description = "ARN of the IAM role used by Lambda functions that need read access to this bucket. When set, a bucket policy granting s3:GetObject and s3:ListBucket is created so missing objects return 404 instead of 403."
  type        = string
  default     = ""
}
