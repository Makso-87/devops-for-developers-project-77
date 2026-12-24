locals {
  vm-disks = {
    for value  in var.vms-list :
      "${value}-disk" => "${value}-disk"
  }
}

resource "yandex_compute_disk" "vm-disks" {
  for_each = local.vm-disks

  name = each.value
  type      = "network-ssd"
  size      = 15
  zone      = var.main-zone
  image_id  = var.vm_image_id

  labels = {
    environment = "test"
  }
}

resource "yandex_compute_instance" "vms" {
  for_each = var.vms-list

  name        = each.value
  platform_id = "standard-v3"
  zone        = var.main-zone
  description = "Виртуальна машина №${each.key} для проекта на Terraform"
  allow_stopping_for_update = true

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    disk_id = yandex_compute_disk.vm-disks["${each.value}-disk"].id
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