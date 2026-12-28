```bash
mkdir -p /opt/terraform/modules/sqs_queue
cat <<'EOF' > /opt/terraform/modules/sqs_queue/main.tf
module "sqs_queue" {
  source = "./modules/sqs_queue"
  env    = var.environment
}
EOF
```
