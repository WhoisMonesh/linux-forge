```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_secretsmanager_secret_db.tf
resource "aws_secretsmanager_secret" "db" {
  name = "prod/db"
}
EOF
```
