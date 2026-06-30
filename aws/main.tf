terraform {
  required_version = ">= 1.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.52"
    }
  }

  backend "s3" {
    key     = "terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}

provider "aws" {
  region = "us-east-1"
  default_tags {
    tags = {
      Terraform   = "true"
      Environment = "dev"
      Project     = "tech-challenge"
    }
  }
}

locals {
  cluster_name = "eks-tech-challenge"
}

module "vpc" {
  source       = "../modules/vpc"
  cluster_name = local.cluster_name
}

data "aws_iam_role" "lab" {
  name = var.role_name
}

module "eks" {
  source                   = "../modules/eks"
  cluster_name             = local.cluster_name
  vpc_id                   = module.vpc.vpc_id
  subnet_ids               = module.vpc.private_subnets
  role_arn                 = data.aws_iam_role.lab.arn
  role_name                = var.role_name
  create_policy_attachment = false
  repository_url           = module.ecr.repository_url
  instance_types           = var.node_instance_types
}

module "s3" {
  source          = "../modules/s3"
  bucket_name     = var.bucket_name
  lambda_role_arn = data.aws_iam_role.lab.arn
  tags = {
    Environment = "dev"
  }
}

data "aws_caller_identity" "current" {}

data "aws_eks_cluster_auth" "this" {
  name = module.eks.cluster_name
}

provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_ca_certificate)
  token                  = data.aws_eks_cluster_auth.this.token
}

resource "kubernetes_secret" "internal_auth" {
  metadata {
    name      = "internal-auth-secret"
    namespace = "default"
  }

  data = {
    INTERNAL_AUTH_TOKEN = var.internal_auth_token
  }

  type = "Opaque"
}
