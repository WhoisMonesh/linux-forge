```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_dynamodb_table_locks.tf
resource "aws_dynamodb_table" "locks" {
  name = "terraform-locks"
}
EOF
```
