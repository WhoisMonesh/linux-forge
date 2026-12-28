```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/max_nodes.tf
variable "max_nodes" {
  type    = number
  default = 10
}
EOF
```
