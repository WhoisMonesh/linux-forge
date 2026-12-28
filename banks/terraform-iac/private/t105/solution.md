```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_otel_4318.tf
resource "aws_security_group" "sg_otel_4318" {
  name = "sg_otel_4318"
  ingress {
    from_port = 4318
    to_port   = 4318
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
