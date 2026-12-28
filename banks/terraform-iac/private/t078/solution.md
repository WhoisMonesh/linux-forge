```bash
mkdir -p /opt/terraform/modules/sns_topic
cat <<'EOF' > /opt/terraform/modules/sns_topic/main.tf
module "sns_topic" {
  source = "./modules/sns_topic"
  env    = var.environment
}
EOF
```
