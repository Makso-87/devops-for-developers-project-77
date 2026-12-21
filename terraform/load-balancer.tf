resource "yandex_alb_backend_group" "terraform-project-backend-group" {
  name = "terraform-project-backend-group"
  description = "Группа бекэндов балансировщика нагрузки проекта на Terraform"

  http_backend {
    name             = "terraform-project-backend"
    weight           = 1
    port             = 3000
    target_group_ids = [yandex_alb_target_group.main.id]

    healthcheck {
      timeout  = "10s"
      interval = "2s"
      healthcheck_port = 3000
      http_healthcheck {
        path = "/login"
      }
    }
  }
}

resource "yandex_alb_http_router" "terraform-project-virtual-router" {
  name = "terraform-project-virtual-router"
}

resource "yandex_alb_virtual_host" "terraform-project-virtual-host" {
  name           = "terraform-project-virtual-host"
  http_router_id = yandex_alb_http_router.terraform-project-virtual-router.id

  route {
    name = "http-virtual-route"
    http_route {
      http_route_action {
        backend_group_id = yandex_alb_backend_group.terraform-project-backend-group.id
      }
    }
  }
}

resource "yandex_alb_load_balancer" "application-load-balancer" {
  name       = "application-load-balancer"
  network_id = yandex_vpc_network.main.id
  description = "Балансировщик нагрузки проекта на Terraform"
  security_group_ids = [yandex_vpc_security_group.balancer-security-group.id]

  allocation_policy {
    location {
      zone_id   = "ru-central1-d"
      subnet_id = yandex_vpc_subnet.main.id
    }
  }

  listener {
    name = "http-listener"
    endpoint {
      address {
        external_ipv4_address {}
      }
      ports = [80]
    }
    http {
       redirects {
         http_to_https = true
       }
    }
  }

  # listener {
  #   name = "https-listener"
  #   endpoint {
  #     address {
  #       external_ipv4_address {}
  #     }
  #     ports = [443]
  #   }
  #   http {
  #     handler {
  #       http_router_id = yandex_alb_http_router.terraform-project-virtual-router.id
  #     }
  #   }
  # }
}