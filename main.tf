terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

variable "content" {
  type    = string
  default = "Hello from Jenkins Terraform"
}

locals {
  filename = "jenkins-output.txt"
}

resource "local_file" "demo" {
  filename = local.filename
  content  = var.content
}

output "created_file" {
  value = local_file.demo.filename
}
