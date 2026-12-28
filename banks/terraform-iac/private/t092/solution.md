```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_postgres_priv.tf
resource "aws_security_group" "sg_postgres_priv" {
  name = "sg_postgres_priv"
  ingress {
    from_port = 5432
    to_port   = 5432
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
