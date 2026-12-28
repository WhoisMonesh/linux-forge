```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_kms_key_data.tf
resource "aws_kms_key" "data" {
  description = "Data KMS key"
}
EOF
```
