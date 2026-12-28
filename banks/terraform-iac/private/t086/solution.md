```bash
mkdir -p /opt/terraform/modules/grafana_amg
cat <<'EOF' > /opt/terraform/modules/grafana_amg/main.tf
module "grafana_amg" {
  source = "./modules/grafana_amg"
  env    = var.environment
}
EOF
```
