module "ecr_api" {
  source          = "../modules/ecr"
  repository_name = "tech-challenge-repo"
}

module "ecr_auth" {
  source          = "../modules/ecr"
  repository_name = "tech-challenge-user-authentication-repo"
}

module "ecr_authz" {
  source          = "../modules/ecr"
  repository_name = "tech-challenge-user-authorizer-repo"
}

module "ecr_notif" {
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
