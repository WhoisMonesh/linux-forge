```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_subnet_private_a.tf
resource "aws_subnet" "private_a" {
  cidr_block = "10.0.2.0/24"
}
EOF
```
