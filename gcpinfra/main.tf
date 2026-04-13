module "vm" {
  source       = "./vm"
  project_id   = var.project_id
  region       = var.region
  zone         = "us-central1-a"
  machine_type = "e2-medium"
  disk_size_gb = 200
}

module "dns" {
  source     = "./dns"
  project_id = var.project_id
  dns_name   = "monami-ai.ru."
  vm_ip      = module.vm.vm_ip
}

module "iam" {
  source     = "./iam"
  project_id = var.project_id
}
