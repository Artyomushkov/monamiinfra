variable "project_id" {
  description = "The GCP project ID"
  type        = string
  default     = "instant-maxim-474909-b0"
}

variable "region" {
  description = "The GCP region"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "The GCP zone"
  type        = string
  default     = "us-central1-a"
}

variable "machine_type" {
  description = "The machine type for the VM instance"
  type        = string
  default     = "e2-medium"
}

variable "disk_size_gb" {
  description = "The size of the boot disk in GB"
  type        = number
  default     = 200
}