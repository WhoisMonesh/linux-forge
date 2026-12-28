```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_s3_bucket_backups.tf
resource "aws_s3_bucket" "backups" {
  bucket = "prod-backups-lf"
}
EOF
```
