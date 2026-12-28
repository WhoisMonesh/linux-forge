```bash
mkdir -p /opt/terraform/modules/lambda_fn
cat <<'EOF' > /opt/terraform/modules/lambda_fn/main.tf
module "lambda_fn" {
  source = "./modules/lambda_fn"
  env    = var.environment
}
EOF
```
