variable "queue_name" {
  description = "Name of the SQS queue"
  type        = string
}

variable "tags" {
  description = "Map of tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "message_retention_seconds" {
  description = "Seconds SQS retains a message (60–1209600)"
  type        = number
  default     = 345600
}

variable "visibility_timeout_seconds" {
  description = "Visibility timeout in seconds (0–43200)"
  type        = number
  default     = 30
}

variable "receive_wait_time_seconds" {
  description = "Long-polling wait time in seconds (0–20)"
  type        = number
  default     = 20
}

variable "max_receive_count" {
  description = "Max receive attempts before routing to DLQ"
  type        = number
  default     = 5
}
