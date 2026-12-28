```bash
mkdir -p /opt/terraform/modules/redis
cat <<'EOF' > /opt/terraform/modules/redis/main.tf
module "redis" {
  source = "./modules/redis"
  env    = var.environment
}
EOF
```
