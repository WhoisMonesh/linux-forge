```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/enable_nat.tf
variable "enable_nat" {
  type    = bool
  default = true
}
EOF
```
