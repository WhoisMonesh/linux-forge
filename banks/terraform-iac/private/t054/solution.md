```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/multi_az.tf
variable "multi_az" {
  type    = bool
  default = true
}
EOF
```
