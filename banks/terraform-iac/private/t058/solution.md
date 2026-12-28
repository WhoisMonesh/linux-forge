```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/waf_enabled.tf
variable "waf_enabled" {
  type    = bool
  default = true
}
EOF
```
