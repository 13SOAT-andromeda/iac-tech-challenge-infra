terraform {
  required_version = ">= 1.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "tech-challenge-bucket-andromeda-local"
    key    = "tech-challenge-infra-local/terraform.tfstate"
    region = "us-east-1"

    endpoints = {
      s3  = "http://localhost:4566"
      iam = "http://localhost:4566"
      sts = "http://localhost:4566"
    }

    access_key                  = "test"
    secret_key                  = "test"
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = false
    use_path_style              = true
  }
}

provider "aws" {
  region     = "us-east-1"
  access_key = "test"
  secret_key = "test"

  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = false
  s3_use_path_style           = true

  endpoints {
    ec2      = "http://localhost:4566"
    rds      = "http://localhost:4566"
    s3       = "http://localhost:4566"
    iam      = "http://localhost:4566"
    sts      = "http://localhost:4566"
    dynamodb = "http://localhost:4566"
    sns      = "http://localhost:4566"
    sqs      = "http://localhost:4566"
    lambda   = "http://localhost:4566"
    ecr      = "http://localhost:4566"
    eks      = "http://localhost:4566"
    cloudwatch = "http://localhost:4566"
    logs     = "http://localhost:4566"
  }

  default_tags {
    tags = {
      Terraform   = "true"
      Environment = "localstack"
      Project     = "tech-challenge"
    }
  }
}

locals {
  cluster_name = "eks-tech-challenge-local"
}

resource "aws_iam_role" "eks_local" {
  name = "eks-local-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{ Action = "sts:AssumeRole", Effect = "Allow", Principal = { Service = "eks.amazonaws.com" } }]
  })
}

module "vpc" {
  source       = "../modules/vpc"
  cluster_name = local.cluster_name
}

# No LocalStack PRO, o EKS funciona como uma camada sobre o Docker/K3s
module "eks" {
  source         = "../modules/eks"
  cluster_name   = local.cluster_name
  vpc_id         = module.vpc.vpc_id
  subnet_ids     = module.vpc.private_subnets
  role_arn       = aws_iam_role.eks_local.arn
  role_name      = aws_iam_role.eks_local.name
  repository_url = module.ecr_api.repository_url
}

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

# Lambdas Reais (PackageType Image)
module "lambda_user_authentication" {
  source        = "../modules/lambda"
  function_name = "tech-challenge-user-authentication"
  package_type  = "Image"
  image_uri     = "${module.ecr_auth.repository_url}:${var.image_tag}"
  role_arn      = aws_iam_role.eks_local.arn
  timeout       = 120
  memory_size   = 1024
  environment_variables = {
    DB_HOST             = "172.18.0.1"
    DB_PORT             = "4512"
    DB_NAME             = var.db_name
    DB_USER             = var.db_user
    DB_PASSWORD         = var.db_password
    DB_SSLMODE          = "disable"
    JWT_SECRET          = var.jwt_secret
    JWT_REFRESH_SECRET  = var.jwt_secret
    DYNAMODB_TABLE_NAME = "user-authentication-token"
    DYNAMODB_ENDPOINT   = "http://172.18.0.1:4566"
    AWS_REGION          = "us-east-1"
    PROJECT_ENV         = "localstack"
    DD_TRACE_ENABLED    = "false"
    DD_SERVERLESS_LOGS_ENABLED = "false"
    DD_API_KEY          = "disabled"
  }
}

module "lambda_user_authorizer" {
  source        = "../modules/lambda"
  function_name = "tech-challenge-user-authorizer"
  package_type  = "Image"
  image_uri     = "${module.ecr_authz.repository_url}:${var.image_tag}"
  role_arn      = aws_iam_role.eks_local.arn
  timeout       = 120
  memory_size   = 1024
  environment_variables = {
    JWT_SECRET          = var.jwt_secret
    JWT_ISSUER          = "tech-challenge"
    DYNAMODB_TABLE_NAME = "user-authentication-token"
    DYNAMODB_ENDPOINT   = "http://172.18.0.1:4566"
    AWS_REGION          = "us-east-1"
    PROJECT_ENV         = "localstack"
    DD_API_KEY          = "disabled"
  }
}

module "lambda_notification_service" {
  source        = "../modules/lambda"
  function_name = "tech-challenge-notification-service"
  package_type  = "Image"
  image_uri     = "${module.ecr_notif.repository_url}:${var.image_tag}"
  role_arn      = aws_iam_role.eks_local.arn
  environment_variables = {
    AWS_REGION  = "us-east-1"
    SNS_TOPIC   = aws_sns_topic.catalog_events.arn
    PROJECT_ENV = "localstack"
  }
}

# Catalog API Infrastructure
resource "aws_sns_topic" "catalog_events" {
  name = "catalog-events-topic"
}

module "ecr_catalog" {
  source          = "../modules/ecr"
  repository_name = "tech-challenge-catalog-api-repo"
}

module "sqs_catalog_events" {
  source     = "../modules/sqs"
  queue_name = "catalog-events-queue"
}

resource "aws_sns_topic_subscription" "catalog_events_sqs_target" {
  topic_arn = aws_sns_topic.catalog_events.arn
  protocol  = "sqs"
  endpoint  = module.sqs_catalog_events.queue_arn
}

resource "aws_sqs_queue_policy" "catalog_events_allow_sns" {
  queue_url = module.sqs_catalog_events.queue_url

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = "*"
        Action    = "sqs:SendMessage"
        Resource  = module.sqs_catalog_events.queue_arn
        Condition = {
          ArnEquals = {
            "aws:SourceArn" = aws_sns_topic.catalog_events.arn
          }
        }
      }
    ]
  })
}

# Orders → Catalog: fila que o catalog-api consome para processar OrderApproved
module "sqs_orders_approved" {
  source     = "../modules/sqs"
  queue_name = "orders-approved-queue"
}

output "orders_approved_queue_url" {
  value = module.sqs_orders_approved.queue_url
}

output "catalog_events_topic_arn" {
  value = aws_sns_topic.catalog_events.arn
}
