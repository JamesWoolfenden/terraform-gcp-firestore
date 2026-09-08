resource "google_kms_crypto_key" "firestore" {
  name            = "firestore-key"
  key_ring        = google_kms_key_ring.firestore.id
  rotation_period = "2592000s"

  lifecycle {
    prevent_destroy = true
  }
}
