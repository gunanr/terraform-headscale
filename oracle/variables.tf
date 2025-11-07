variable "tenancy_ocid" {
  description = "OCID of your tenancy"
  type        = string
}

variable "user_ocid" {
  description = "OCID of the user"
  type        = string
}

variable "fingerprint" {
  description = "Fingerprint of the API key"
  type        = string
}

variable "private_key_path" {
  description = "Path to the private API key"
  type        = string
}

variable "region" {
  description = "Oracle Cloud region"
  type        = string
  default     = "us-chicago-1"
}

variable "compartment_id" {
  description = "OCID of the compartment (root or custom)"
  type        = string
}

variable "ssh_public_key" {
  description = "Public SSH key"
  type        = string
}

variable "headscale_domain" {
  description = "Domain for Headscale"
  type        = string
}

variable "headscale_email" {
  description = "Email for Let's Encrypt"
  type        = string
}

variable "cf_api_token" {
  description = "Cloudflare DNS-01 API token"
  type        = string
  sensitive   = true
}

variable "source_image_id" {
  description = "OCID of the source image for the instance"
  type        = string
  default     = ""
}
