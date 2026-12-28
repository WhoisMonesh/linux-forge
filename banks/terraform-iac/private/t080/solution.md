```bash
mkdir -p /opt/terraform/modules/api_gateway
cat <<'EOF' > /opt/terraform/modules/api_gateway/main.tf
module "api_gateway" {
  source = "./modules/api_gateway"
  env    = var.environment
}
EOF
```
