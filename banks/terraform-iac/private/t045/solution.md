```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/eks_version.tf
variable "eks_version" {
  type    = string
  default = "1.31"
}
EOF
```
