```bash
mkdir -p /opt/terraform/modules/secrets_mgr
cat <<'EOF' > /opt/terraform/modules/secrets_mgr/main.tf
module "secrets_mgr" {
  source = "./modules/secrets_mgr"
  env    = var.environment
}
EOF
```
