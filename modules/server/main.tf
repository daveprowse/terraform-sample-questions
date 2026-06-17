# ============================================================
# Child Module: modules/server/main.tf
# Demonstrates module inputs and outputs
# Called from root main.tf as module "server"
# ============================================================

variable "owner" {
  type        = string
  description = "Name of the server owner"
}

# Module output — referenced in root as module.server.server_info
output "server_info" {
  description = "Basic server info string"
  value       = "Server owned by: ${var.owner}"
}