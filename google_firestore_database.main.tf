resource "google_firestore_database" "main" {
  name                              = var.name
  location_id                       = var.location_id
  type                              = var.type
  concurrency_mode                  = var.concurrency_mode
  app_engine_integration_mode       = "DISABLED"
  point_in_time_recovery_enablement = var.point_in_time_recovery_enablement
  delete_protection_state           = "DELETE_PROTECTION_ENABLED"
  deletion_policy                   = "PREVENT"

  cmek_config {
    kms_key_name = var.kms_key_name
  }
}
