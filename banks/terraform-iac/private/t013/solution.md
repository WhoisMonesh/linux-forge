```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_db_instance_postgres.tf
resource "aws_db_instance" "postgres" {
  engine = "postgres"
}
EOF
```
