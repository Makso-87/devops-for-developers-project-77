resource "yandex_vpc_address" "terraform-project-balancer-ip" {
  name = "terraform-project-balancer-ip"

  external_ipv4_address {
    zone_id = var.main-zone
  }
}

resource "yandex_alb_backend_group" "terraform-project-backend-group" {
  name = "terraform-project-backend-group"
  description = "Группа бекэндов балансировщика нагрузки проекта на Terraform"

  http_backend {
    name             = "terraform-project-backend"
    weight           = 1
    port             = 3000
    target_group_ids = [yandex_alb_target_group.main.id]

    healthcheck {
      timeout  = "2s"
      interval = "3s"
      healthy_threshold = 2
      unhealthy_threshold = 3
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
      http_match {
        path { prefix = "/" }
      }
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
      zone_id   = var.main-zone
      subnet_id = yandex_vpc_subnet.main.id
    }
  }

  listener {
    name = "http-listener"
    endpoint {
      address {
        external_ipv4_address {
           address = yandex_vpc_address.terraform-project-balancer-ip.external_ipv4_address[0].address
        }
      }
      ports = [80]
    }
    http {
       redirects {
         http_to_https = true
       }
    }
  }

  listener {
    name = "https-listener"
    endpoint {
      address {
        external_ipv4_address {
           address = yandex_vpc_address.terraform-project-balancer-ip.external_ipv4_address[0].address
        }
      }
      ports = [443]
    }

    tls {
      default_handler {
        certificate_ids = [data.yandex_cm_certificate.maksodas-cert.id]
        http_handler {
          http_router_id = yandex_alb_http_router.terraform-project-virtual-router.id
        }
      }
    }

  }
}