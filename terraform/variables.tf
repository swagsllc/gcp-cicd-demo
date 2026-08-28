variable "project_id" {
  type = string
}

variable "bucket_name" {
  type = string
}

variable "region" {
  type    = string
  default = "us-east4"
}

variable "force_destroy" {
  type        = bool
  default     = false
  description = "Passed through to the module. true for dev/stage, false for prod."
}

variable "environment" {
  type        = string
  description = "Used for labeling only — workspace selection is what actually isolates state, this is just for tagging the resource itself."
}
