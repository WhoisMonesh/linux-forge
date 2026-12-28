```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/log_retention_days.tf
variable "log_retention_days" {
  type    = number
  default = 30
}
EOF
```
