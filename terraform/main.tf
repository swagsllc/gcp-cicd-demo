module "gcs_bucket" {
  source = "git::https://github.com/swagsllc/terraform-google-gcs-bucket.git?ref=v1.0.0"

  project_id    = var.project_id
  bucket_name   = var.bucket_name
  location      = var.region
  force_destroy = var.force_destroy

  labels = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

output "bucket_name" {
  value = module.gcs_bucket.bucket_name
}
