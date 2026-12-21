resource "yandex_compute_instance" "vm-1" {
  name        = "vm-1"
  platform_id = "standard-v3"
  zone        = "ru-central1-d"
  description = "Виртуальна машина №1 для проекта на Terraform"

  resources {
    core_fraction = 20
    cores  = 2
    memory = 1
  }

  boot_disk {
    disk_id = yandex_compute_disk.vm-1-disk.id
  }

  network_interface {
    nat       = true
    subnet_id = yandex_vpc_subnet.main.id
    security_group_ids = [yandex_vpc_security_group.vm-security-group.id]
  }

  metadata = {
    ssh-keys = "${var.vm_user}:${file("~/.ssh/id_ed25519.pub")}"
  }
}

resource "yandex_compute_disk" "vm-1-disk" {
  name      = "vm-1-disk"
  type      = "network-ssd"
  size      = 15
  zone      = "ru-central1-d"
  image_id  = var.vm_image_id

  labels = {
    environment = "test"
  }
}

# resource "yandex_compute_instance" "vm-2" {
#   name        = "vm-2"
#   platform_id = "standard-v3"
#   zone        = "ru-central1-d"
#   description = "Виртуальна машина №1 для проекта на Terraform"
#
#   resources {
#     core_fraction = 20
#     cores  = 2
#     memory = 1
#   }
#
#   boot_disk {
#     disk_id = yandex_compute_disk.vm-2-disk.id
#   }
#
#   network_interface {
#     nat       = true
#     subnet_id = yandex_vpc_subnet.main.id
#     security_group_ids = [yandex_vpc_security_group.vm-security-group.id]
#   }
#
#   metadata = {
#     ssh-keys = "ubuntu:${file("~/.ssh/id_ed25519.pub")}"
#   }
# }
#
# resource "yandex_compute_disk" "vm-2-disk" {
#   name      = "vm-2-disk"
#   type      = "network-ssd"
#   size      = 15
#   zone      = "ru-central1-d"
#   image_id  = var.vm_image_id
#
#   labels = {
#     environment = "test"
#   }
# }