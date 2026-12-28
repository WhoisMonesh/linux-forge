```bash
mkdir -p /opt/terraform/modules/eks
cat <<'EOF' > /opt/terraform/modules/eks/main.tf
module "eks" {
  source = "./modules/eks"
  env    = var.environment
}
EOF
```
