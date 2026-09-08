variable "name" {
  type        = string
  description = "Name of the Firestore database, use (default) for the project default database"
  default     = "(default)"

  validation {
    condition     = length(trimspace(var.name)) > 0
    error_message = "var.name must be a non-empty string"
  }
}

variable "location_id" {
  type        = string
  description = "Location of the Firestore database, a region or a multi-region such as nam5 or eur3"
  default     = "eur3"

  validation {
    condition     = length(trimspace(var.location_id)) > 0
    error_message = "var.location_id must be a non-empty string"
  }
}

variable "type" {
  type        = string
  description = "Firestore database type"
  default     = "FIRESTORE_NATIVE"

  validation {
    condition     = contains(["FIRESTORE_NATIVE", "DATASTORE_MODE"], var.type)
    error_message = "var.type must be FIRESTORE_NATIVE or DATASTORE_MODE"
  }
}

variable "kms_key_name" {
  type        = string
  description = "Resource name of the Cloud KMS key used to encrypt the Firestore database (CMEK)"

  validation {
    condition     = length(trimspace(var.kms_key_name)) > 0
    error_message = "var.kms_key_name must be a non-empty string"
  }
}

variable "concurrency_mode" {
  type        = string
  description = "Concurrency control mode for transactions; PESSIMISTIC is the Firestore Native default, OPTIMISTIC_WITH_ENTITY_GROUPS is Datastore mode only"
  default     = "OPTIMISTIC"

  validation {
    condition     = contains(["OPTIMISTIC", "PESSIMISTIC", "OPTIMISTIC_WITH_ENTITY_GROUPS"], var.concurrency_mode)
    error_message = "var.concurrency_mode must be OPTIMISTIC, PESSIMISTIC or OPTIMISTIC_WITH_ENTITY_GROUPS"
  }
}

variable "point_in_time_recovery_enablement" {
  type        = string
  description = "Whether point-in-time recovery is enabled; disabling reduces storage cost for non-production databases"
  default     = "POINT_IN_TIME_RECOVERY_ENABLED"

  validation {
    condition     = contains(["POINT_IN_TIME_RECOVERY_ENABLED", "POINT_IN_TIME_RECOVERY_DISABLED"], var.point_in_time_recovery_enablement)
    error_message = "var.point_in_time_recovery_enablement must be POINT_IN_TIME_RECOVERY_ENABLED or POINT_IN_TIME_RECOVERY_DISABLED"
  }
}
