# VPC with non-overlapping CIDR
resource "digitalocean_vpc" "headscale" {
  name     = "headscale-vpc"
  region   = var.region
  ip_range = "172.16.0.0/20" # 172.16.0.0 - 172.16.15.255
}