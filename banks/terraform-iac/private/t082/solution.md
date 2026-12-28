```bash
mkdir -p /opt/terraform/modules/opensearch
cat <<'EOF' > /opt/terraform/modules/opensearch/main.tf
module "opensearch" {
  source = "./modules/opensearch"
  env    = var.environment
}
EOF
```
