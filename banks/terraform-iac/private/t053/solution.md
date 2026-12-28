```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/backup_window.tf
variable "backup_window" {
  type    = string
  default = "02:00-03:00"
}
EOF
```
