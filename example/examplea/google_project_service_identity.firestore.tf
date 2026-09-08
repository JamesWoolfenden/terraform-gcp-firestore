resource "google_project_service_identity" "firestore" {
  provider = google-beta
  service  = "firestore.googleapis.com"
}
