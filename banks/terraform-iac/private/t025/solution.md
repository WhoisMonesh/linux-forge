```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_autoscaling_group_web.tf
resource "aws_autoscaling_group" "web" {
  min_size = 2
}
EOF
```
