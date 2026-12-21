resource "yandex_vpc_network" "main" {
  name = "terraform-project-net"
}

resource "yandex_vpc_subnet" "main" {
  name = "terraform-project-subnet"
  zone           = "ru-central1-d"
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = ["10.5.0.0/24"]
  folder_id      = var.folder_id
}