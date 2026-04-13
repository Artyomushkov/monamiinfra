variable "project_id" {
    description = "The GCP project ID"
    type        = string
    default     = "instant-maxim-474909-b0"
}

variable "dns_name" {
  description = "The DNS name for the managed zone"
  type        = string
  default     = "monami-ai.ru."
}

variable "vm_ip" {
  description = "The external IP address of the VM instance"
  type        = string
}