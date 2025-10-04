variable "azure_subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "cftoken" {
  type = string
  sensitive   = true
}