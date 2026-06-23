# Cloud Run v2 Service Deployed via Direct VPC Egress
resource "google_cloud_run_v2_service" "run_service" {
  name                = "hikari-test-service"
  location            = var.region
  deletion_protection = false

  template {
    containers {
      image = "asia-northeast3-docker.pkg.dev/${var.project_id}/run-images/sample-client:latest"
      
      env {
        name  = "DB_HOST"
        value = google_sql_database_instance.mysql.private_ip_address
      }
      env {
        name  = "DB_PORT"
        value = "3306"
      }
      env {
        name  = "DB_NAME"
        value = google_sql_database.db.name
      }
      env {
        name  = "DB_USER"
        value = google_sql_user.user.name
      }
      env {
        name  = "DB_PASSWORD"
        value = var.db_password
      }
      
      ports {
        container_port = 8080
      }

      startup_probe {
        timeout_seconds   = 2
        period_seconds    = 5
        failure_threshold = 6
        http_get {
          path = "/health"
        }
      }
    }

    # Configuration for Direct VPC Egress (Recommended)
    vpc_access {
      network_interfaces {
        network    = google_compute_network.vpc.id
        subnetwork = google_compute_subnetwork.subnet.id
      }
      egress = "PRIVATE_RANGES_ONLY"
    }

    # If you want to use the legacy VPC Connector instead, 
    # comment out vpc_access block above and uncomment this block:
    # vpc_access {
    #   connector = google_vpc_access_connector.connector.id
    #   egress    = "PRIVATE_RANGES_ONLY"
    # }
  }

  traffic {
    type    = "TRAFFIC_TARGET_ALLOCATION_TYPE_LATEST"
    percent = 100
  }
}
