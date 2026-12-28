```bash
mkdir -p /opt/terraform/modules/vpc
cat <<'EOF' > /opt/terraform/modules/vpc/main.tf
module "vpc" {
  source = "./modules/vpc"
  env    = var.environment
}
EOF
```
