```bash
mkdir -p /opt/terraform/modules/acm_cert
cat <<'EOF' > /opt/terraform/modules/acm_cert/main.tf
module "acm_cert" {
  source = "./modules/acm_cert"
  env    = var.environment
}
EOF
```
