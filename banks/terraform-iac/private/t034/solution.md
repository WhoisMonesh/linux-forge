```bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/aws_region.tf
variable "aws_region" {
  type    = string
  default = "ap-south-1"
}
EOF
```
