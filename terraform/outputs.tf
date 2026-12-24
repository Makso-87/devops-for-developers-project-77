output "database_host" {
  value = yandex_mdb_postgresql_cluster.terraform-project-pg-cluster.host[0].fqdn
}

output "database_port" {
  value = one(yandex_vpc_security_group.db-security-group.ingress).port
}

output "balancer_ip" {
  value = yandex_alb_load_balancer.application-load-balancer.listener[0].endpoint[0].address[0].external_ipv4_address[0].address
}

output "webservers" {
  value = {
      for server_name, server in yandex_compute_instance.vms :
      server.name => server.network_interface[0].nat_ip_address
  }
}

output "datadog_monitor_id" {
  value = datadog_monitor.HTTP_check_for_hostname.id
}