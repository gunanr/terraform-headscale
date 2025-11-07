output "instance_public_ip" {
  value = oci_core_instance.headscale.public_ip
}

output "headscale_url" {
  value = "https://${var.headscale_domain}"
}

output "ssh_command" {
  value = "ssh -i ~/.oci/oci_api_key.pem rocky@${oci_core_instance.headscale.public_ip}"
}

output "vcn_id" {
  value = oci_core_vcn.headscale_vcn.id
}

output "subnet_id" {
  value = oci_core_subnet.public_subnet.id
}