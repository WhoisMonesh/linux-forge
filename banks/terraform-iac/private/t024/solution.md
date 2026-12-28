```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_cloudwatch_log_group_app.tf
resource "aws_cloudwatch_log_group" "app" {
  name = "/app/prod"
}
EOF
```
