```bash
mkdir -p /opt/terraform/modules/waf_acl
cat <<'EOF' > /opt/terraform/modules/waf_acl/main.tf
module "waf_acl" {
  source = "./modules/waf_acl"
  env    = var.environment
}
EOF
```
