```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/owner_team.tf
variable "owner_team" {
  type    = string
  default = "platform"
}
EOF
```
