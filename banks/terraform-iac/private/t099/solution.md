```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_loki_push.tf
resource "aws_security_group" "sg_loki_push" {
  name = "sg_loki_push"
  ingress {
    from_port = 3100
    to_port   = 3100
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
