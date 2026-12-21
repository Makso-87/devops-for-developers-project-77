terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 1.11"
}

provider "yandex" {
  zone  = "ru-central1-d"
  token = var.yc_iam_token
  folder_id = var.folder_id
}