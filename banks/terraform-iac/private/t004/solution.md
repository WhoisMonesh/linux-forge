```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_internet_gateway_igw.tf
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
}
EOF
```
