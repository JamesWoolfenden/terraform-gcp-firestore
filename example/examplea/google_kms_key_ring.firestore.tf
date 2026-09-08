resource "google_kms_key_ring" "firestore" {
  name     = "firestore-keyring"
  location = "eur3"
}
