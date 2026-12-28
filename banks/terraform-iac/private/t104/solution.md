```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_otel_4317.tf
resource "aws_security_group" "sg_otel_4317" {
  name = "sg_otel_4317"
  ingress {
    from_port = 4317
    to_port   = 4317
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
