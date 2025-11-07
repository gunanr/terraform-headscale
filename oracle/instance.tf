resource "oci_core_instance" "headscale" {
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name
  compartment_id      = var.compartment_id
  shape               = "VM.Standard.A1.Flex"
  display_name        = "headscale-headnode"

  create_vnic_details {
    subnet_id        = oci_core_subnet.public_subnet.id
    assign_public_ip = true
    nsg_ids          = [oci_core_network_security_group.headscale_nsg.id]
  }

  shape_config {
    ocpus         = 1
    memory_in_gbs = 1
  }

  source_details {
    source_type = "image"
    source_id   = data.oci_core_images.oracle_linux.images[0].id
    #source_id   = data.oci_core_images.rocky_linux.images[0].id
  }

  metadata = {
    ssh_authorized_keys = var.ssh_public_key
    user_data           = base64encode(
      templatefile("${path.module}/cloud-init.yaml", {
        HEADSCALE_DOMAIN = var.headscale_domain
        HEADSCALE_EMAIL  = var.headscale_email
        CF_API_TOKEN     = var.cf_api_token
      })
    )
  }

  lifecycle {
    ignore_changes = [metadata["user_data"]]
  }
}
