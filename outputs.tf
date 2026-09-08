output "id" {
  value       = google_firestore_database.main.id
  description = "ID of the Firestore database"
}

output "name" {
  value       = google_firestore_database.main.name
  description = "Name of the Firestore database"
}

output "uid" {
  value       = google_firestore_database.main.uid
  description = "System-generated UUID of the Firestore database"
}
