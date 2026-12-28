```bash
mkdir -p /opt/terraform/modules/kms_key
cat <<'EOF' > /opt/terraform/modules/kms_key/main.tf
module "kms_key" {
  source = "./modules/kms_key"
  env    = var.environment
}
EOF
```
