```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_app_8080.tf
resource "aws_security_group" "sg_app_8080" {
  name = "sg_app_8080"
  ingress {
    from_port = 8080
    to_port   = 8080
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
