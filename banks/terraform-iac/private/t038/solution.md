```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/min_nodes.tf
variable "min_nodes" {
  type    = number
  default = 2
}
EOF
```
