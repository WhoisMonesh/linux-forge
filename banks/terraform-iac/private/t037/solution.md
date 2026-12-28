```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/instance_type.tf
variable "instance_type" {
  type    = string
  default = "t3.medium"
}
EOF
```
