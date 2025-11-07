output "droplet_ip" {
  value = digitalocean_droplet.headscale.ipv4_address
}

output "headscale_url" {
  value = "https://${var.headscale_domain}"
}

output "ssh_command" {
  value = "ssh root@${digitalocean_droplet.headscale.ipv4_address}"
}