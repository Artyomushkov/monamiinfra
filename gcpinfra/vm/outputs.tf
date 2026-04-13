output "vm_ip" {
    description = "The external IP address of the VM instance"
    value       = google_compute_address.mon_ami_address.address
}