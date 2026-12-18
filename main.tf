terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

variable "content" {
  type = string
}

resource "local_file" "demo" {
  filename = "jenkins-output.txt"
  content  = var.content
}

output "created_file" {
  value = local_file.demo.filename
}
