# floating-ip.tf (New: Reserve and assign static IP)
resource "digitalocean_floating_ip" "headscale" {
  droplet_id   = digitalocean_droplet.headscale.id  # Auto-assign to Droplet
  region       = var.region                         # Same as Droplet (e.g., nyc3)

  # Optional: lifecycle to prevent accidental destruction
  lifecycle {
    prevent_destroy = true  # Protects the IP from terraform destroy
  }
}

# Optional: If you want to detach/re-attach manually later
# resource "digitalocean_floating_ip_assignment" "headscale" {
#   droplet_id   = digitalocean_droplet.headscale.id
#   ip_address   = digitalocean_floating_ip.headscale.ip_address
# }
