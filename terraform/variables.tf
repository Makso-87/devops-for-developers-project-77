variable "yc_iam_token" {
  sensitive = true
}

variable "folder_id" {}
variable "vm_image_id" {}

variable "user" {
  description = "Основной пользователь"
  type        = string
}

variable "vm_user" {
  description = "Логин пользователя, создаваемого в ВМ"
  type        = string
  default     = "makso"
}

variable "db_user" {
  description = "Логин пользователя создаваемой базы данных"
  type        = string
  default     = "makso"
}

variable "db_password" {
  description = "Пароль пользователя создаваемой базы данных"
  type        = string
  sensitive = true
}

