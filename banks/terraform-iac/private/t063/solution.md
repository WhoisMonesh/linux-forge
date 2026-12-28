```bash
mkdir -p /opt/terraform/modules/rds
cat <<'EOF' > /opt/terraform/modules/rds/main.tf
module "rds" {
  source = "./modules/rds"
  env    = var.environment
}
EOF
```
