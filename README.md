# Terraform 004 Sample Questions Lab

A hands-on Terraform lab demonstrating key concepts covered in the **Terraform 004 Sample Questions** video.

©️ Dave Prowse

📺 **Watch the video:** https://youtu.be/9E8T3C4-R1A

📄 **Free Terraform 004 Cram Sheet & Sample Questions:** https://prowse.tech/terraform-cramsheet

🎓 **Full Terraform 004 Video Course (free 10-day trial):** https://learning.oreilly.com/course/hashicorp-certified-terraform/9780135909560/

---

## What This Lab Covers

- `terraform init`, `terraform validate`, `terraform plan`, `terraform apply`
- Variables with and without defaults
- Child modules and referencing module outputs
- Built-in functions: `split()`, `tonumber()`, list indexing

## Requirements

- Terraform installed (v1.0+)
- No cloud credentials required — uses the `hashicorp/local` provider only

## Usage

```bash
git clone https://github.com/daveprowse/terraform-sample-questions
cd terraform-sample-questions
terraform init
terraform validate
terraform plan
terraform apply
```

When prompted, enter your name for the `file_owner` variable.

## Lab Structure

```
├── main.tf                  # Root module
└── modules/
    └── server/
        └── main.tf          # Child module
```

---

## About

Created by **Dave Prowse** — author of the best-selling A+ Exam Cram and HashiCorp Certified Terraform Associate (004) Video Course (Top 10 on O'Reilly).

- 🌐 Website: https://prowse.tech
- 🎥 YouTube: https://youtube.com/@prowsetech
- 💬 Discord: https://discord.com/invite/mggw8VGzUp