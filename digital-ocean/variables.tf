variable "do_token" {
  description = "DigitalOcean API token"
  type        = string
  sensitive   = true
}

variable "ssh_key_name" {
  description = "Name of SSH key in DigitalOcean"
  type        = string
  default     = "headscale-key"
}

variable "region" {
  description = "DigitalOcean region"
  type        = string
  default     = "nyc3" # NYC - low latency US
}

variable "headscale_domain" {
  description = "Domain for Headscale (e.g., hs.yourdomain.com)"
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

variable "ssh_public_key" {
  description = "Your SSH public key (full string, e.g., ssh-ed25519 AAA...)"
  type        = string
  sensitive   = true
}