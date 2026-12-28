```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_route_table_pub_rt.tf
resource "aws_route_table" "pub_rt" {
  vpc_id = aws_vpc.main.id
}
EOF
```
