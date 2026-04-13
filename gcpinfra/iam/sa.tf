resource "google_service_account" "ssh_user_sa" {
  project = var.project_id
  account_id   = "ssh-vm-login-sa"
  display_name = "Service Account for VM SSH Access"
}

resource "google_project_iam_member" "os_login_role" {
  project = var.project_id
  role    = "roles/compute.osLogin"
  member  = "serviceAccount:${google_service_account.ssh_user_sa.email}"
}

resource "google_service_account_key" "ssh_user_key" {
  service_account_id = google_service_account.ssh_user_sa.name
  public_key_type    = "TYPE_X509_PEM_FILE"
}

resource "local_file" "service_account_key_file" {
  content  = base64decode(google_service_account_key.ssh_user_key.private_key)
  filename = "sa_key_file.json"
}
