```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_rabbit_5672.tf
resource "aws_security_group" "sg_rabbit_5672" {
  name = "sg_rabbit_5672"
  ingress {
    from_port = 5672
    to_port   = 5672
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
