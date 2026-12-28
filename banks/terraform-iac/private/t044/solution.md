```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/redis_node_type.tf
variable "redis_node_type" {
  type    = string
  default = "cache.t4g.small"
}
EOF
```
