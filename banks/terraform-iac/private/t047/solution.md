```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/domain_name.tf
variable "domain_name" {
  type    = string
  default = "app.example.com"
}
EOF
```
