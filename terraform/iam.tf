# Fetch project metadata to retrieve Project Number
data "google_project" "project" {
  project_id = var.project_id
}

# Grant Cloud SQL Client role to default Compute Service Account
resource "google_project_iam_member" "cloudsql_client" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${data.google_project.project.number}-compute@developer.gserviceaccount.com"
}

# Expose Service URL for testing
output "cloud_run_url" {
  value       = google_cloud_run_v2_service.run_service.uri
  description = "The URL of the deployed Cloud Run service"
}
