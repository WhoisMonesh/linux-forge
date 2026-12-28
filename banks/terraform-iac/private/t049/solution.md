```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/cost_center.tf
variable "cost_center" {
  type    = string
  default = "eng-core"
}
EOF
```
