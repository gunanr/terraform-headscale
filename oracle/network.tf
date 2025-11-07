# VCN
resource "oci_core_vcn" "headscale_vcn" {
  compartment_id = var.compartment_id
  cidr_blocks    = ["172.16.0.0/16"]
  display_name   = "headscale-vcn"
  dns_label      = "headscale"
}

# Internet Gateway
resource "oci_core_internet_gateway" "igw" {
  compartment_id = var.compartment_id
  vcn_id         = oci_core_vcn.headscale_vcn.id
  display_name   = "headscale-igw"
}

# Route Table
resource "oci_core_route_table" "public_rt" {
  compartment_id = var.compartment_id
  vcn_id         = oci_core_vcn.headscale_vcn.id
  display_name   = "headscale-public-rt"

  route_rules {
    network_entity_id = oci_core_internet_gateway.igw.id
    destination       = "0.0.0.0/0"
    destination_type  = "CIDR_BLOCK"
  }
}

# Public Subnet
resource "oci_core_subnet" "public_subnet" {
  compartment_id             = var.compartment_id
  vcn_id                     = oci_core_vcn.headscale_vcn.id
  cidr_block                 = "172.16.0.0/24"
  display_name               = "headscale-public-subnet"
  dns_label                  = "public"
  route_table_id             = oci_core_route_table.public_rt.id
  prohibit_public_ip_on_vnic = false
}