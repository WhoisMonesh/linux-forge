```bash
mkdir -p /opt/terraform/modules/kafka_msk
cat <<'EOF' > /opt/terraform/modules/kafka_msk/main.tf
module "kafka_msk" {
  source = "./modules/kafka_msk"
  env    = var.environment
}
EOF
```
