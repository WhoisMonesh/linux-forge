```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_https_only.tf
resource "aws_security_group" "sg_https_only" {
  name = "sg_https_only"
  ingress {
    from_port = 443
    to_port   = 443
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
