```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/spot_enabled.tf
variable "spot_enabled" {
  type    = bool
  default = false
}
EOF
```
