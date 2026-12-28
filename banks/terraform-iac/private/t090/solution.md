```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_http_redirect.tf
resource "aws_security_group" "sg_http_redirect" {
  name = "sg_http_redirect"
  ingress {
    from_port = 80
    to_port   = 80
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
