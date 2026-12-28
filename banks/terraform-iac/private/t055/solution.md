```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/kms_rotation.tf
variable "kms_rotation" {
  type    = bool
  default = true
}
EOF
```
