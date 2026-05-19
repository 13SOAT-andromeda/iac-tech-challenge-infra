module "sqs_payment_order_events" {
  source     = "../modules/sqs"
  queue_name = "payment-order-events-queue"
}

module "sqs_orders_payment_events" {
  source     = "../modules/sqs"
  queue_name = "orders-payment-events-queue"
}

module "sqs_notification_events" {
  source     = "../modules/sqs"
  queue_name = "notification-events-queue"
}

module "sqs_catalog_events" {
  source     = "../modules/sqs"
  queue_name = "catalog-events-queue"
}

# Fila consumida pelo catalog-api para processar eventos OrderApproved
module "sqs_orders_approved" {
  source     = "../modules/sqs"
  queue_name = "orders-approved-queue"
}

resource "aws_sqs_queue_policy" "payment_order_events" {
  queue_url = module.sqs_payment_order_events.queue_url
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = "*"
      Action    = "sqs:SendMessage"
      Resource  = module.sqs_payment_order_events.queue_arn
      Condition = { ArnEquals = { "aws:SourceArn" = aws_sns_topic.orders_events.arn } }
    }]
  })
}

resource "aws_sqs_queue_policy" "orders_payment_events" {
  queue_url = module.sqs_orders_payment_events.queue_url
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = "*"
      Action    = "sqs:SendMessage"
      Resource  = module.sqs_orders_payment_events.queue_arn
      Condition = { ArnEquals = { "aws:SourceArn" = aws_sns_topic.payment_events.arn } }
    }]
  })
}

resource "aws_sqs_queue_policy" "notification_events" {
  queue_url = module.sqs_notification_events.queue_url
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = "*"
      Action    = "sqs:SendMessage"
      Resource  = module.sqs_notification_events.queue_arn
      Condition = { ArnEquals = { "aws:SourceArn" = aws_sns_topic.notification_events.arn } }
    }]
  })
}

resource "aws_sqs_queue_policy" "catalog_events" {
  queue_url = module.sqs_catalog_events.queue_url
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = "*"
      Action    = "sqs:SendMessage"
      Resource  = module.sqs_catalog_events.queue_arn
      Condition = { ArnEquals = { "aws:SourceArn" = aws_sns_topic.catalog_events.arn } }
    }]
  })
}
