```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/alb_idle_timeout.tf
variable "alb_idle_timeout" {
  type    = number
  default = 60
}
EOF
```
