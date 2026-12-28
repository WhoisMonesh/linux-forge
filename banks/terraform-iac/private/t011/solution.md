```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_s3_bucket_tfstate.tf
resource "aws_s3_bucket" "tfstate" {
  bucket = "org-tfstate-lf"
}
EOF
```
