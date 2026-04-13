resource "google_service_account" "mon_ami_vm_sa" {
  project      = var.project_id
  account_id   = "mon-ami-vm-sa"
  display_name = "Custom SA for VM Instance"
}

resource "google_compute_address" "mon_ami_address" {
  project = var.project_id
  name = "mon-ami-address"
  region = var.region
}

resource "google_compute_instance" "mon_ami_vm" {
    project      = var.project_id
	name         = "mon-ami-vm"
	machine_type = var.machine_type
	zone         = var.zone

	boot_disk {
		initialize_params {
			image = "debian-cloud/debian-12"
			size  = var.disk_size_gb
			type  = "pd-balanced"
		}
	}

	network_interface {
		network = "default"
		access_config {
            nat_ip = google_compute_address.mon_ami_address.address
        }
	}

    service_account {
        email  = google_service_account.mon_ami_vm_sa.email
        scopes = ["https://www.googleapis.com/auth/cloud-platform"]
    }
	tags         = ["allow-egress-http-https"]
	metadata = {
    	"ssh-keys" = "monamiapp123:ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJKDFT/tD2VhenkuO3Vz+0yHp+nYJ5RaIMPY8MvU+j18 aushkov@C10665"
  	}
}
