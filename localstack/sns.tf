resource "aws_sns_topic" "catalog_events" {
  name = "catalog-events-topic"
}

resource "aws_sns_topic" "orders_events" {
  name = "orders-events-topic"
}

resource "aws_sns_topic" "payment_events" {
  name = "payment-events-topic"
}

resource "aws_sns_topic" "notification_events" {
  name = "notification-events-topic"
}

resource "aws_sns_topic_subscription" "payment_order_events" {
  topic_arn = aws_sns_topic.orders_events.arn
  protocol  = "sqs"
  endpoint  = module.sqs_payment_order_events.queue_arn
}

# Filter policy ensures Orders only receives the payment events it handles,
# since Payments may publish other event types to the same topic.
resource "aws_sns_topic_subscription" "orders_payment_events" {
  topic_arn           = aws_sns_topic.payment_events.arn
  protocol            = "sqs"
  endpoint            = module.sqs_orders_payment_events.queue_arn
  filter_policy_scope = "MessageAttributes"
  filter_policy = jsonencode({
    event_type = ["payment.checkout_created", "payment.approved", "payment.failed"]
  })
}

resource "aws_sns_topic_subscription" "notification_events" {
  topic_arn = aws_sns_topic.notification_events.arn
  protocol  = "sqs"
  endpoint  = module.sqs_notification_events.queue_arn
}

resource "aws_sns_topic_subscription" "catalog_events" {
  topic_arn = aws_sns_topic.catalog_events.arn
  protocol  = "sqs"
  endpoint  = module.sqs_catalog_events.queue_arn
}
