```bash
mkdir -p /opt/terraform/modules/vpn_gateway
cat <<'EOF' > /opt/terraform/modules/vpn_gateway/main.tf
module "vpn_gateway" {
  source = "./modules/vpn_gateway"
  env    = var.environment
}
EOF
```
