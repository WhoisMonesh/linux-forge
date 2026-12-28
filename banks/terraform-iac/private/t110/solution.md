```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_ntp_123.tf
resource "aws_security_group" "sg_ntp_123" {
  name = "sg_ntp_123"
  ingress {
    from_port = 123
    to_port   = 123
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
