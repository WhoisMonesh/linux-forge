```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/vpc_cidr.tf
variable "vpc_cidr" {
  type    = string
  default = "10.10.0.0/16"
}
EOF
```
