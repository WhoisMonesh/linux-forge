```bash
mkdir -p /opt/terraform/modules/iam_role
cat <<'EOF' > /opt/terraform/modules/iam_role/main.tf
module "iam_role" {
  source = "./modules/iam_role"
  env    = var.environment
}
EOF
```
