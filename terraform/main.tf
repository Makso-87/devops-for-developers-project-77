terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 1.11"
}

// Terraform должен знать ключ, для выполнения команд по API

// Определение переменной, которую нужно будет задать
variable "yc_token" {
  sensitive: true
  }

provider "yandex" {
  zone  = "ru-central1-a"
  token = var.yc_token
}
