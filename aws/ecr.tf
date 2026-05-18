module "ecr" {
  source          = "../modules/ecr"
  repository_name = var.repository_name
}

module "ecr_user_authentication" {
  source          = "../modules/ecr"
  repository_name = "tech-challenge-user-authentication-repo"
}

module "ecr_user_authorizer" {
  source          = "../modules/ecr"
  repository_name = "tech-challenge-user-authorizer-repo"
}

module "ecr_notification_service" {
  source          = "../modules/ecr"
  repository_name = "tech-challenge-notification-service-repo"
}

module "ecr_catalog_api" {
  source          = "../modules/ecr"
  repository_name = "tech-challenge-catalog-api-repo"
}

module "ecr_orders_api" {
  source          = "../modules/ecr"
  repository_name = "tech-challenge-orders-api-repo"
}

module "ecr_payment_api" {
  source          = "../modules/ecr"
  repository_name = "tech-challenge-payment-api-repo"
}

module "ecr_users_api" {
  source          = "../modules/ecr"
  repository_name = "tech-challenge-users-api-repo"
}
