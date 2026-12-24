locals {
  db_user_list = {
    1 = {
      name = var.db_user
      password = var.db_password
    }
  }
}

resource "yandex_mdb_postgresql_cluster" "terraform-project-pg-cluster" {
  name        = "terraform-project-pg-cluster"
  environment = "PRESTABLE"
  network_id  = yandex_vpc_network.main.id
  security_group_ids = [yandex_vpc_security_group.db-security-group.id]

  config {
    version = 17
    resources {
      resource_preset_id = "b2.medium"
      disk_type_id       = "network-hdd"
      disk_size          = 10
    }
    postgresql_config = {
      max_connections = 200
    }
  }

  maintenance_window {
    type = "WEEKLY"
    day  = "SAT"
    hour = 12
  }

  host {
    zone      = var.main-zone
    subnet_id = yandex_vpc_subnet.main.id
  }
}

resource "yandex_mdb_postgresql_database" "terraform-project-db" {
  cluster_id = yandex_mdb_postgresql_cluster.terraform-project-pg-cluster.id
  name       = "terraform-project-db"
  owner      = yandex_mdb_postgresql_user.db_users[1].name
}

resource "yandex_mdb_postgresql_user" "db_users" {
  for_each =  local.db_user_list

  cluster_id = yandex_mdb_postgresql_cluster.terraform-project-pg-cluster.id
  name       = each.value.name
  password   = each.value.password
}