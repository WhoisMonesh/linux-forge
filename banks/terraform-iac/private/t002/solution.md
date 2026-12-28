```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_subnet_public_a.tf
resource "aws_subnet" "public_a" {
  cidr_block = "10.0.1.0/24"
}
EOF
```
