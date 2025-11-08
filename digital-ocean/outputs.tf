output "droplet_ip" {
  #value = digitalocean_droplet.headscale.ipv4_address
  value       = digitalocean_floating_ip.headscale.ip_address
  description = "Static Floating IP assigned to the Headscale Droplet"
}

output "headscale_url" {
  value = "https://${var.headscale_domain}"
}

output "ssh_command" {
  value = "ssh root@${digitalocean_droplet.headscale.ipv4_address}"
}

output "floating_ip_id" {
  value       = digitalocean_floating_ip.headscale.id
  description = "ID of the reserved Floating IP (for re-attachment)"
}
