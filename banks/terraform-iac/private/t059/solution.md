```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/dns_ttl.tf
variable "dns_ttl" {
  type    = number
  default = 300
}
EOF
```
