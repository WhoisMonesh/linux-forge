```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_lb_alb.tf
resource "aws_lb" "alb" {
  load_balancer_type = "application"
}
EOF
```
