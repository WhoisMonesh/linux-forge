```bash
mkdir -p /opt/terraform/modules/route53_zone
cat <<'EOF' > /opt/terraform/modules/route53_zone/main.tf
module "route53_zone" {
  source = "./modules/route53_zone"
  env    = var.environment
}
EOF
```
