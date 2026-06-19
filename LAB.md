# Terraform 004 Sample Questions Lab

A hands-on lab covering all 5 question topics.

See the corresponding YouTube video with 5 sample questions here: https://youtu.be/9E8T3C4-R1A

©️ Dave Prowse

---

## Lab Structure

```
terraform_lab/
├── main.tf
└── modules/
    └── server/
        └── main.tf
```

---

## How to Run

```bash
terraform init      # Downloads local provider, initializes module
terraform validate  # Q2: Check for syntax errors
terraform plan      # Q3: Will prompt for file_owner (no default)
terraform apply     # Enter your name when prompted, observe outputs
terraform destroy   # Clean up when done
```

---

## File 1: main.tf (root module)

```hcl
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
```

---

## File 2: modules/server/main.tf (child module)

```hcl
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
```

---

## What Each Step Demonstrates

| Step | Question Topic | What to Observe |
|------|---------------|-----------------|
| `terraform init` | Q1 - terraform init | Provider download, module initialization, lock file created |
| `terraform validate` | Q2 - Basic Commands | Syntax check with no provider/backend access |
| `terraform plan` | Q3 - Variables | Prompt for `file_owner` — no default set |
| `terraform apply` | Q4 - Modules | `module.server.server_info` output appears |
| Output values | Q5 - Functions | `prefix_length = 24` extracted from CIDR string |

---

## Deliberate Break Exercise

After a successful apply, try these to reinforce exam concepts:

1. **Break validate:** Add a deliberate syntax error (e.g. missing `}`) and run `terraform validate`
2. **Override a variable:** Run `terraform apply -var="cidr_block=192.168.0.0/16"` and observe prefix length changes to `16`
3. **Inspect state:** Run `terraform state list` and `terraform state show local_file.output_file`
4. **Check the output file:** `cat hello_terraform.txt`

---

## Notes

- No cloud credentials required — uses `hashicorp/local` provider only
- `file_owner` intentionally has no default to demonstrate interactive prompt behavior
- Module output syntax: `module.<module_name>.<output_name>`
- Functions used: `split()`, `tonumber()`, list indexing `[1]`