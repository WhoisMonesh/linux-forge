```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_s3_bucket_assets.tf
resource "aws_s3_bucket" "assets" {
  bucket = "prod-assets-lf"
}
EOF
```
