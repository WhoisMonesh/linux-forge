```bash
mkdir -p /opt/terraform/modules/s3_bucket
cat <<'EOF' > /opt/terraform/modules/s3_bucket/main.tf
module "s3_bucket" {
  source = "./modules/s3_bucket"
  env    = var.environment
}
EOF
```
