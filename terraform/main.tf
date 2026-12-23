terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }

    datadog = {
      source  = "DataDog/datadog"
      version = "~> 4.0"
    }
  }
  required_version = ">= 1.11"
}

provider "yandex" {
  zone  = "ru-central1-d"
  token = var.yc_iam_token
  folder_id = var.folder_id
}

provider "datadog" {
  api_key = var.datadog_api_key
  app_key = var.datadog_application_key
}