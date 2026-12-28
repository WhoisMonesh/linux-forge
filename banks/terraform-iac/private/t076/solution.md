```bash
mkdir -p /opt/terraform/modules/cloudfront
cat <<'EOF' > /opt/terraform/modules/cloudfront/main.tf
module "cloudfront" {
  source = "./modules/cloudfront"
  env    = var.environment
}
EOF
```
