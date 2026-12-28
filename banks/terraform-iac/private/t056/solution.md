```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/bucket_versioning.tf
variable "bucket_versioning" {
  type    = bool
  default = true
}
EOF
```
