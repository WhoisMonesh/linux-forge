```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_route53_zone_corp.tf
resource "aws_route53_zone" "corp" {
  name = "corp.internal"
}
EOF
```
