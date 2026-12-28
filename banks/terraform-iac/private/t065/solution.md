```bash
mkdir -p /opt/terraform/modules/alb
cat <<'EOF' > /opt/terraform/modules/alb/main.tf
module "alb" {
  source = "./modules/alb"
  env    = var.environment
}
EOF
```
