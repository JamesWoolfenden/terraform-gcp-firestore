# holden:ignore:HLD_TF_026 — examples intentionally use ../../ to reference the local module root
# holden:ignore:HLD_TF_065: for expansion
module "firestore" {
  source       = "../../"
  name         = "example-database"
  location_id  = "eur3"
  type         = "FIRESTORE_NATIVE"
  kms_key_name = google_kms_crypto_key.firestore.id

  depends_on = [time_sleep.wait_for_kms_iam]
}
