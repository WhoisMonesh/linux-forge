```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/db_engine_version.tf
variable "db_engine_version" {
  type    = string
  default = "16.3"
}
EOF
```
