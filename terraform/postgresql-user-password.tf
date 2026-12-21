resource "yandex_mdb_postgresql_user" "pg-cluster-user-password" {
  cluster_id = yandex_mdb_postgresql_cluster.terraform-project-pg-cluster.id
  name       = "pg-cluster-user-password"
  password   = var.db_password
  conn_limit = 50
}