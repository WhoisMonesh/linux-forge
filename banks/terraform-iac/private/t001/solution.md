```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_vpc_main.tf
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}
EOF
```
