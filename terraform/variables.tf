variable "yc_iam_token" {
  sensitive = true
}

variable "datadog_api_key" {
  sensitive = true
}

variable "datadog_application_key" {
  sensitive = true
}

variable "vms-list" {
  type = map(string)
}

variable "main-zone" {
  type = string
}

variable "cidr_all" {
  type = string
}

variable "folder_id" {}
variable "vm_image_id" {}

variable "vm_user" {
  description = "Логин пользователя, создаваемого в ВМ"
  type        = string
  default     = "makso"
}

variable "db_name" {
  description = "Имя создаваемой базы данных"
  type        = string
}

variable "db_user" {
  description = "Логин пользователя создаваемой базы данных"
  type        = string
}

variable "db_password" {
  description = "Пароль пользователя создаваемой базы данных"
  type        = string
  sensitive = true
}

