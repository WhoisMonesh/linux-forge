```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/app_port.tf
variable "app_port" {
  type    = number
  default = 8080
}
EOF
```
