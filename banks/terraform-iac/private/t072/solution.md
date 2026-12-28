```bash
mkdir -p /opt/terraform/modules/nat_gateway
cat <<'EOF' > /opt/terraform/modules/nat_gateway/main.tf
module "nat_gateway" {
  source = "./modules/nat_gateway"
  env    = var.environment
}
EOF
```
