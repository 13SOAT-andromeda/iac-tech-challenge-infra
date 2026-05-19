output "repository_url" {
  description = "The URL of the ECR repository"
  value       = module.ecr_api.repository_url
}

output "ecr_user_authentication_url" {
  description = "The URL of the ECR repository for user validation"
  value       = module.ecr_auth.repository_url
}

output "ecr_user_authorizer_url" {
  description = "The URL of the ECR repository for user authentication"
  value       = module.ecr_authz.repository_url
}

output "ecr_notification_service_url" {
  description = "The URL of the ECR repository for notification service"
  value       = module.ecr_notif.repository_url
}

output "lambda_user_authentication_arn" {
  description = "The ARN of the user authentication lambda"
  value       = module.lambda_user_authentication.function_arn
}

output "lambda_user_authorizer_arn" {
  description = "The ARN of the user authorizer lambda"
  value       = module.lambda_user_authorizer.function_arn
}

output "lambda_notification_service_arn" {
  description = "The ARN of the notification service lambda"
  value       = module.lambda_notification_service.function_arn
}

output "state_bucket_arn" {
  description = "The ARN of the S3 bucket for state and artifacts"
  value       = module.s3.bucket_arn
}

output "ecr_catalog_api_url" {
  description = "ECR URL for the Catalog API"
  value       = module.ecr_catalog_api.repository_url
}

output "ecr_orders_api_url" {
  description = "ECR URL for the Orders API"
  value       = module.ecr_orders_api.repository_url
}

output "ecr_payment_api_url" {
  description = "ECR URL for the Payment API"
  value       = module.ecr_payment_api.repository_url
}

output "ecr_users_api_url" {
  description = "ECR URL for the Users API"
  value       = module.ecr_users_api.repository_url
}

output "orders_approved_queue_url" {
  description = "URL da fila SQS consumida pelo catalog-api para OrderApproved"
  value       = module.sqs_orders_approved.queue_url
}

output "catalog_events_topic_arn" {
  description = "ARN do tópico SNS de eventos do catalog-api"
  value       = aws_sns_topic.catalog_events.arn
}
