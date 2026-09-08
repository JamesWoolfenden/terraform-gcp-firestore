resource "google_kms_crypto_key_iam_member" "firestore_service_agent" {
  crypto_key_id = google_kms_crypto_key.firestore.id
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:${google_project_service_identity.firestore.email}"
}
