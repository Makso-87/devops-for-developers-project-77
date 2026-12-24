# Группа безопасности для виртуальных машин
resource "yandex_vpc_security_group" "vm-security-group" {
  name        = "vm-security-group"
  description = "Группа безопасности для виртуальных машин"
  network_id  = yandex_vpc_network.main.id

  labels = {
    my-label = "vm-security-group-label"
  }

  ingress {
    protocol       = "TCP"
    description    = "Правило виртуальных машин для SSH"
    v4_cidr_blocks = [var.cidr_all]
    port           = 22
  }

  ingress {
    protocol          = "TCP"
    description       = "Правило для входящего трафика от балансировщика"
    security_group_id = yandex_vpc_security_group.balancer-security-group.id
    port              = 3000
  }

  egress {
    protocol       = "ANY"
    description    = "Правило исходящего трафика для виртуальных машин"
    v4_cidr_blocks = [var.cidr_all]
  }
}

# Группа безопасности для балансировщика
resource "yandex_vpc_security_group" "balancer-security-group" {
  name        = "balancer-security-group"
  description = "Группа безопасности для балансировщика"
  network_id  = yandex_vpc_network.main.id

  labels = {
    my-label = "balancer-security-group-label"
  }

  ingress {
    protocol       = "TCP"
    description    = "Правило для балансера HTTP"
    v4_cidr_blocks = [var.cidr_all]
    port           = 80
  }

  ingress {
    protocol       = "TCP"
    description    = "Правило для балансера HTTPS"
    v4_cidr_blocks = [var.cidr_all]
    port           = 443
  }

  ingress {
    protocol       = "TCP"
    description    = "Правило балансера для проверки состояния"
    predefined_target = "loadbalancer_healthchecks"
    port           = 30080
  }

  ingress {
    protocol       = "TCP"
    description    = "Правило балансера для 3000 порта"
    v4_cidr_blocks = [var.cidr_all]
    port           = 3000
  }

  egress {
    protocol       = "ANY"
    description    = "Правило исходящего трафика для балансера"
    v4_cidr_blocks = [var.cidr_all]
  }
}

# Группа безопасности для базы данных
resource "yandex_vpc_security_group" "db-security-group" {
  name        = "db-security-group"
  description = "Группа безопасности для базы данных"
  network_id  = yandex_vpc_network.main.id

  labels = {
    my-label = "db-security-group-label"
  }

  ingress {
    protocol       = "TCP"
    description    = "Правило для БД"
    security_group_id = yandex_vpc_security_group.vm-security-group.id
    port           = 6432
  }
}