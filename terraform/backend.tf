terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }

  # Deliberately empty — bucket/prefix supplied at `terraform init` time via
  # -backend-config flags, so dev/stage share one bucket and prod points at
  # a different one, all from this same set of .tf files.
  backend "gcs" {}
}
