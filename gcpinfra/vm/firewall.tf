resource "google_compute_firewall" "allow_egress_http_https" {
  project     = var.project_id
  name        = "allow-egress-http-https"
  network     = "default"
  direction   = "INGRESS"
  description = "Allow egress traffic on TCP ports 80 and 443"

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags        = ["allow-egress-http-https"]
}