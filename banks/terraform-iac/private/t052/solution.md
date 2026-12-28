```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/replica_count.tf
variable "replica_count" {
  type    = number
  default = 3
}
EOF
```
