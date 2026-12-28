```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_dns_53.tf
resource "aws_security_group" "sg_dns_53" {
  name = "sg_dns_53"
  ingress {
    from_port = 53
    to_port   = 53
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
