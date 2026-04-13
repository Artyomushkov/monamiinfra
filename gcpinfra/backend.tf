terraform {
  backend "gcs" {
    bucket = "monami-infra-state-bucket"
    prefix = "terraform/state"
  }
}
