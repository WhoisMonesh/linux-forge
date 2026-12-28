```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_launch_template_app.tf
resource "aws_launch_template" "app" {
  instance_type = "t3.small"
}
EOF
```
