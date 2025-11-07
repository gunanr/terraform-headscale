resource "oci_core_network_security_group" "headscale_nsg" {
  compartment_id = var.compartment_id
  vcn_id         = oci_core_vcn.headscale_vcn.id
  display_name   = "headscale-nsg"
}

# SSH
resource "oci_core_network_security_group_security_rule" "ingress_ssh" {
  network_security_group_id = oci_core_network_security_group.headscale_nsg.id
  direction                 = "INGRESS"
  protocol                  = "6"
  source                    = "0.0.0.0/0"
  source_type               = "CIDR_BLOCK"
  tcp_options {
    destination_port_range {
      min = 22
      max = 22
    }
  }
}

# HTTPS TCP
resource "oci_core_network_security_group_security_rule" "ingress_https_tcp" {
  network_security_group_id = oci_core_network_security_group.headscale_nsg.id
  direction                 = "INGRESS"
  protocol                  = "6"
  source                    = "0.0.0.0/0"
  source_type               = "CIDR_BLOCK"
  tcp_options {
    destination_port_range {
      min = 443
      max = 443
    }
  }
}

# HTTPS UDP (QUIC)
resource "oci_core_network_security_group_security_rule" "ingress_https_udp" {
  network_security_group_id = oci_core_network_security_group.headscale_nsg.id
  direction                 = "INGRESS"
  protocol                  = "17"
  source                    = "0.0.0.0/0"
  source_type               = "CIDR_BLOCK"
  udp_options {
    destination_port_range {
      min = 443
      max = 443
    }
  }
}

# DERP/STUN
resource "oci_core_network_security_group_security_rule" "ingress_derp" {
  network_security_group_id = oci_core_network_security_group.headscale_nsg.id
  direction                 = "INGRESS"
  protocol                  = "17"
  source                    = "0.0.0.0/0"
  source_type               = "CIDR_BLOCK"
  udp_options {
    destination_port_range {
      min = 3478
      max = 3478
    }
  }
}

# gRPC
resource "oci_core_network_security_group_security_rule" "ingress_grpc" {
  network_security_group_id = oci_core_network_security_group.headscale_nsg.id
  direction                 = "INGRESS"
  protocol                  = "6"
  source                    = "0.0.0.0/0"
  source_type               = "CIDR_BLOCK"
  tcp_options {
    destination_port_range {
      min = 50443
      max = 50443
    }
  }
}