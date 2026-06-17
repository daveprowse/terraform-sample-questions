# ============================================================
# Terraform 004 Sample Questions Lab
# Demonstrates: validate, variables, modules, functions
# Uses local provider — no cloud credentials required
# ============================================================

terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

# ============================================================
# Q2 TOPIC: Basic Commands (terraform validate)
# Run: terraform validate
# Terraform checks this file for syntax errors before
# connecting to any provider or backend.
# Try introducing a deliberate syntax error and run validate!
# ============================================================


# ============================================================
# Q3 TOPIC: Variables — with and without defaults
# variable "filename" has a default — no prompt at runtime
# variable "file_owner" has NO default — Terraform will
# prompt you interactively when you run terraform apply
# ============================================================

variable "filename" {
  type        = string
  description = "Name of the output file"
  default     = "hello_terraform.txt"
}

variable "file_owner" {
  type        = string
  description = "Name of the person who owns this file (no default — you will be prompted!)"
  # No default value — Terraform will prompt interactively
}

variable "cidr_block" {
  type        = string
  description = "A CIDR block to parse"
  default     = "10.0.1.0/24"
}


# ============================================================
# Q5 TOPIC: Functions
# Demonstrates split() and tonumber() to extract the
# prefix length from a CIDR block string
# split("/", "10.0.1.0/24") → ["10.0.1.0", "24"]
# [1] → "24"
# tonumber("24") → 24
# ============================================================

locals {
  prefix_length   = tonumber(split("/", var.cidr_block)[1])
  network_address = split("/", var.cidr_block)[0]
}


# ============================================================
# Q4 TOPIC: Modules — calling a child module and referencing
# its output using module.<name>.<output_name> syntax
# See: modules/server/main.tf for the child module
# ============================================================

module "server" {
  source = "./modules/server"
  owner  = var.file_owner
}


# ============================================================
# Outputs — observe results after terraform apply
# ============================================================

output "prefix_length" {
  description = "Extracted prefix length from CIDR block"
  value       = local.prefix_length
}

output "network_address" {
  description = "Extracted network address from CIDR block"
  value       = local.network_address
}

output "server_info" {
  description = "Output from child module"
  value       = module.server.server_info
}

# Create a local file using the local provider
resource "local_file" "output_file" {
  filename = var.filename
  content  = <<-EOT
    Owner: ${var.file_owner}
    CIDR Block: ${var.cidr_block}
    Network Address: ${local.network_address}
    Prefix Length: ${local.prefix_length}
    Server Info: ${module.server.server_info}
  EOT
}