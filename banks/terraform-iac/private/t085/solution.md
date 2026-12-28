```bash
mkdir -p /opt/terraform/modules/prometheus_amp
cat <<'EOF' > /opt/terraform/modules/prometheus_amp/main.tf
module "prometheus_amp" {
  source = "./modules/prometheus_amp"
  env    = var.environment
}
EOF
```
