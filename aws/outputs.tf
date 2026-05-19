output "repository_url" {
  description = "The URL of the ECR repository"
  value       = module.ecr.repository_url
}

output "ecr_user_authentication_url" {
  description = "The URL of the ECR user-authentication repository"
  value       = module.ecr_user_authentication.repository_url
}

output "ecr_user_authorizer_url" {
  description = "The URL of the ECR user-authorizer repository"
  value       = module.ecr_user_authorizer.repository_url
}

output "ecr_notification_service_url" {
  description = "The URL of the ECR notification-service repository"
  value       = module.ecr_notification_service.repository_url
}

output "state_bucket_arn" {
  description = "The ARN of the S3 bucket"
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

output "payments_webhook_url" {
  description = "URL HTTPS do webhook para configurar no Mercado Pago"
  value       = "${aws_apigatewayv2_stage.payments_default.invoke_url}/webhooks/mercadopago"
}
