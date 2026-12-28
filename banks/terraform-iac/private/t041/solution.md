```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/enable_https.tf
variable "enable_https" {
  type    = bool
  default = true
}
EOF
```
