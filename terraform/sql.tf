# 1. Cloud SQL MySQL Instance (Private IP Only)
resource "google_sql_database_instance" "mysql" {
  name             = var.db_instance_name
  database_version = "MYSQL_8_0"
  region           = var.region
  
  # Ensure Peering is created first
  depends_on = [google_service_networking_connection.psa_connection]

  settings {
    tier = "db-g1-small"
    ip_configuration {
      ipv4_enabled    = false
      private_network = google_compute_network.vpc.id
    }
  }

  deletion_protection = false # Set to true for production environments
}

# 2. Database
resource "google_sql_database" "db" {
  name     = var.db_name
  instance = google_sql_database_instance.mysql.name
}

# 3. Database User
resource "google_sql_user" "user" {
  name     = var.db_user
  instance = google_sql_database_instance.mysql.name
  password = var.db_password
  host     = "%"
}
