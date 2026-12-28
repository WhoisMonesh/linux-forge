```bash
mkdir -p /opt/terraform/modules/cloudwatch
cat <<'EOF' > /opt/terraform/modules/cloudwatch/main.tf
module "cloudwatch" {
  source = "./modules/cloudwatch"
  env    = var.environment
}
EOF
```
