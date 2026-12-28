```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/environment.tf
variable "environment" {
  type    = string
  default = "prod"
}
EOF
```
