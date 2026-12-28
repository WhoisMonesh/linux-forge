```bash
mkdir -p /opt/terraform/modules/argocd_addon
cat <<'EOF' > /opt/terraform/modules/argocd_addon/main.tf
module "argocd_addon" {
  source = "./modules/argocd_addon"
  env    = var.environment
}
EOF
```
