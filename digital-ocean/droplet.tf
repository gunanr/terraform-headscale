# Find Rocky Linux 9 image
resource "digitalocean_ssh_key" "headscale" {
  name       = var.ssh_key_name
  public_key = var.ssh_public_key
}

resource "digitalocean_custom_image" "rocky9-x64" {
  name         = "rocky9-x64"
  url          = "https://dl.rockylinux.org/pub/rocky/9/images/x86_64/Rocky-9-GenericCloud-Base.latest.x86_64.qcow2"
  regions      = [var.region]
  #distribution = "Rocky Linux"
  distribution = "CentOS"
  description  = "RockyLinux9 latest qcow image"
}

resource "digitalocean_droplet" "headscale" {
  name     = "headscale-rocky9"
  size     = "s-1vcpu-512mb-10gb"
  image    = digitalocean_custom_image.rocky9-x64.id
  #image    = "rockylinux-9-x64"
  region   = var.region
  vpc_uuid = digitalocean_vpc.headscale.id
  #ipv6     = "true"

  ssh_keys = [digitalocean_ssh_key.headscale.id]

  user_data = templatefile("${path.module}/cloud-init.yaml", {
    HEADSCALE_DOMAIN = var.headscale_domain
    HEADSCALE_EMAIL  = var.headscale_email
    CF_API_TOKEN     = var.cf_api_token
  })

  tags = ["headscale", "rocky9", "4-dollar"]
}
