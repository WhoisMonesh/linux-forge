```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_mysql_priv.tf
resource "aws_security_group" "sg_mysql_priv" {
  name = "sg_mysql_priv"
  ingress {
    from_port = 3306
    to_port   = 3306
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
