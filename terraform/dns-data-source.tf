# Существующая DNS-зона (создана в консоли)
data "yandex_dns_zone" "terraform-project-dns-zone" {
  name      = "terraform-project-dns-zone"
}

# Существующий сертификат в Certificate Manager
data "yandex_cm_certificate" "maksodas-cert" {
  name      = "maksodas-cert"
  # wait_validation = false      # если сертификат уже валидирован
}