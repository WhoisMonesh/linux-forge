```bash
mkdir -p /opt/terraform/modules/dynamodb
cat <<'EOF' > /opt/terraform/modules/dynamodb/main.tf
module "dynamodb" {
  source = "./modules/dynamodb"
  env    = var.environment
}
EOF
```
