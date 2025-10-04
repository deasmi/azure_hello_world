variable "cloudflare_tunnel_token" {
  description = "Cloudflare Tunnel token for authentication"
  type        = string
  sensitive   = true
}

variable "azure_subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

# Uncomment to prompt for CF TOKEN
#variable "cloudflare_api_token" {
#  description = "Cloudflare API token"
#  type        = string
#  sensitive   = true
#}