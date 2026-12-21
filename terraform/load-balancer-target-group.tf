resource "yandex_alb_target_group" "main" {
  name = "terraform-project-target-group"

  target {
    ip_address = yandex_compute_instance.vm-1.network_interface.0.ip_address
    subnet_id = yandex_vpc_subnet.main.id
  }

  # target {
  #   ip_address = yandex_compute_instance.vm-2.network_interface.0.ip_address
  #   subnet_id = yandex_vpc_subnet.main.id
  # }
}