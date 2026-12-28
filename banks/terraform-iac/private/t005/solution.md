```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_nat_gateway_nat.tf
resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
}
EOF
```
