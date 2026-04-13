resource "google_dns_managed_zone" "my_managed_zone" {
  name        = "monami-ai-ru-zone" # A unique name for your managed zone
  dns_name    = "monami-ai.ru." # The DNS name suffix for the zone (must end with a dot)
  description = "Managed zone for monami-ai.ru"
  visibility  = "public"
  project     = var.project_id
}

resource "google_dns_record_set" "ip_record" {
  name         = "monami-ai.ru." 
  type         = "A"                 
  ttl          = 300                  
  managed_zone = google_dns_managed_zone.my_managed_zone.name
  project      = var.project_id

  rrdatas = [var.vm_ip]
}

resource "google_dns_record_set" "txt_verification" {
  project      = var.project_id
  managed_zone = google_dns_managed_zone.my_managed_zone.name
  name         = google_dns_managed_zone.my_managed_zone.dns_name
  type         = "TXT"
  ttl          = 300

  rrdatas = [
    "\"_globalsign-domain-verification=PcgEpBRnljAyFYgwxpL2J7I2TIKG052Iz31PoQ-x_4\"",
  ]
}
