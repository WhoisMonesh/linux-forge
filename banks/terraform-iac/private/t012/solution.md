```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_s3_bucket_logs.tf
resource "aws_s3_bucket" "logs" {
  bucket = "prod-alb-logs-lf"
}
EOF
```
