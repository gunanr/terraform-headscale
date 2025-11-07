#!/bin/bash

# Fetch MongoDB secrets from Bitwarden
BW_ITEM_ORACLE="Oracle Cloud Credentials - Headscale Terraform"
# Get the values from Bitwarden
TENANCY_OCID=$(bw get item "$BW_ITEM_ORACLE" | jq -r '.fields[] | select(.name=="tenancy-ocid") | .value')
USER_OCID=$(bw get item "$BW_ITEM_ORACLE" | jq -r '.fields[] | select(.name=="user-ocid") | .value')
FINGERPRINT=$(bw get item "$BW_ITEM_ORACLE" | jq -r '.fields[] | select(.name=="apikey-fingerprint") | .value')
COMPARTMENT_ID=$(bw get item "$BW_ITEM_ORACLE" | jq -r '.fields[] | select(.name=="compartment-ocid") | .value')
SSH_PUBLIC_KEY=$(bw get item "$BW_ITEM_ORACLE" | jq -r '.fields[] | select(.name=="ssh-public-key") | .value')
HEADSCALE_DOMAIN=$(bw get item "$BW_ITEM_ORACLE" | jq -r '.fields[] | select(.name=="hs-domain") | .value')
HEADSCALE_EMAIL=$(bw get item "$BW_ITEM_ORACLE" | jq -r '.fields[] | select(.name=="hs-email") | .value')
CF_API_TOKEN=$(bw get item "$BW_ITEM_ORACLE" | jq -r '.fields[] | select(.name=="cloudflare-api-token") | .value')

# Create the .env files
umask 027
cat > terraform.tfvars << EOF
tenancy_ocid         = "${TENANCY_OCID}"
user_ocid            = "${USER_OCID}"
fingerprint          = "${FINGERPRINT}"
private_key_path     = "~/.oci/oci_api_key.pem"
compartment_id       = "${COMPARTMENT_ID}"  # root or custom
ssh_public_key       = "${SSH_PUBLIC_KEY}"

headscale_domain     = "${HEADSCALE_DOMAIN}"
headscale_email      = "${HEADSCALE_EMAIL}"
cf_api_token         = "${CF_API_TOKEN}"  # Cloudflare DNS-01 token
EOF
