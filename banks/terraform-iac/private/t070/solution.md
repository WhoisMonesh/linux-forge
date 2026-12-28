```bash
mkdir -p /opt/terraform/modules/bastion
cat <<'EOF' > /opt/terraform/modules/bastion/main.tf
module "bastion" {
  source = "./modules/bastion"
  env    = var.environment
}
EOF
```
