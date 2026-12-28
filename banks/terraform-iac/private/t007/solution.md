```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_instance_web.tf
resource "aws_instance" "web" {
  instance_type = "t3.medium"
}
EOF
```
