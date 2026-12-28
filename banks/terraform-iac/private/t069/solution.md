```bash
mkdir -p /opt/terraform/modules/ecr_repo
cat <<'EOF' > /opt/terraform/modules/ecr_repo/main.tf
module "ecr_repo" {
  source = "./modules/ecr_repo"
  env    = var.environment
}
EOF
```
