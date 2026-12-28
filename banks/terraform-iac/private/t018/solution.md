```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_lb_target_group_api.tf
resource "aws_lb_target_group" "api" {
  port = 8080
}
EOF
```
