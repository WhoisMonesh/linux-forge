```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/ssh_cidr.tf
variable "ssh_cidr" {
  type    = string
  default = "10.0.0.0/8"
}
EOF
```
