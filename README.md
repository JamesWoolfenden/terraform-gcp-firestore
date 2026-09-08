# terraform-gcp-firestore

[![Build Status](https://github.com/JamesWoolfenden/terraform-gcp-firestore/workflows/Verify/badge.svg?branch=master)](https://github.com/JamesWoolfenden/terraform-gcp-firestore)
[![Latest Release](https://img.shields.io/github/release/terraform-gcp-firestore.svg)](https://github.com/JamesWoolfenden/terraform-gcp-firestore/releases/latest)
[![GitHub tag (latest SemVer)](https://img.shields.io/github/tag/JamesWoolfenden/terraform-gcp-firestore.svg?label=latest)](https://github.com/JamesWoolfenden/terraform-gcp-firestore/releases/latest)
![Terraform Version](https://img.shields.io/badge/tf-%3E%3D1.5.0-blue.svg)
[![pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit&logoColor=white)](https://github.com/pre-commit/pre-commit)

Terraform module for a CMEK-encrypted Firestore database with point-in-time
recovery and both layers of deletion protection. Exercises holden's
`google_firestore_database` policies.

## Usage

Add **module.firestore.tf** to your code:-

```terraform
module "firestore" {
  source       = "jameswoolfenden/firestore/gcp"
  version      = "0.0.1"
  name         = "example-database"
  location_id  = "eur3"
  type         = "FIRESTORE_NATIVE"
  kms_key_name = google_kms_crypto_key.firestore.id
}
```

`deletion_policy = "PREVENT"` stops Terraform destroying the database and
`delete_protection_state = "DELETE_PROTECTION_ENABLED"` stops the GCP API
doing so; both must be relaxed before the database can be removed. The KMS
key must live in a location compatible with `location_id` — a multi-region
database needs a multi-region key.

<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Requirements

No requirements.

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_google"></a> [google](#provider\_google) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [google_firestore_database.main](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/firestore_database) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_concurrency_mode"></a> [concurrency\_mode](#input\_concurrency\_mode) | Concurrency control mode for transactions; PESSIMISTIC is the Firestore Native default, OPTIMISTIC\_WITH\_ENTITY\_GROUPS is Datastore mode only | `string` | `"OPTIMISTIC"` | no |
| <a name="input_kms_key_name"></a> [kms\_key\_name](#input\_kms\_key\_name) | Resource name of the Cloud KMS key used to encrypt the Firestore database (CMEK) | `string` | n/a | yes |
| <a name="input_location_id"></a> [location\_id](#input\_location\_id) | Location of the Firestore database, a region or a multi-region such as nam5 or eur3 | `string` | `"eur3"` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the Firestore database, use (default) for the project default database | `string` | `"(default)"` | no |
| <a name="input_point_in_time_recovery_enablement"></a> [point\_in\_time\_recovery\_enablement](#input\_point\_in\_time\_recovery\_enablement) | Whether point-in-time recovery is enabled; disabling reduces storage cost for non-production databases | `string` | `"POINT_IN_TIME_RECOVERY_ENABLED"` | no |
| <a name="input_type"></a> [type](#input\_type) | Firestore database type | `string` | `"FIRESTORE_NATIVE"` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | ID of the Firestore database |
| <a name="output_name"></a> [name](#output\_name) | Name of the Firestore database |
| <a name="output_uid"></a> [uid](#output\_uid) | System-generated UUID of the Firestore database |
<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->

## Help

**Got a question?**

File a GitHub [issue](https://github.com/JamesWoolfenden/terraform-gcp-firestore/issues).

## Copyrights

Copyright © 2019-2026 [Jim Woolfenden](https://github.com/JamesWoolfenden)

## License

See [LICENSE](LICENSE) for full details.


<!-- BEGINNING OF PRE-COMMIT-PIKE DOCS HOOK -->
The Terraform resource required is:

```golang
# apply role
resource "google_project_iam_custom_role" "terraform_pike" {
  project     = "pike-477416"
  role_id     = "terraform_pike"
  title       = "terraform_pike"
  description = "A user with least privileges"
  permissions = [
    "appengine.applications.get",
    "datastore.databases.create",
    "datastore.databases.delete",
    "datastore.databases.get",
    "datastore.databases.getMetadata",
    "datastore.databases.update",
    "datastore.operations.get",
    "resourcemanager.projects.get"
  ]
}

# plan role
resource "google_project_iam_custom_role" "terraform_pike_plan" {
  project     = "pike-477416"
  role_id     = "terraform_pike_plan"
  title       = "terraform_pike_plan"
  description = "A user with least privileges"
  permissions = [
    "appengine.applications.get",
    "datastore.databases.get",
    "datastore.operations.get",
    "resourcemanager.projects.get"
  ]
}


```
<!-- END OF PRE-COMMIT-PIKE DOCS HOOK -->
