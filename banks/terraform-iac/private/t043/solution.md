```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/db_allocated_gb.tf
variable "db_allocated_gb" {
  type    = number
  default = 50
}
EOF
```
