# GCP IAM writes return success 30-60s before the grant is enforceable, and
# google_firestore_database validates CMEK access at create time, so depends_on
# ordering alone can still lose the race on a first apply from clean state.
resource "time_sleep" "wait_for_kms_iam" {
  depends_on = [google_kms_crypto_key_iam_member.firestore_service_agent]

  create_duration = "60s"
}
