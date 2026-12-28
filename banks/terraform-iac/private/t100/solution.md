```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_vault_api.tf
resource "aws_security_group" "sg_vault_api" {
  name = "sg_vault_api"
  ingress {
    from_port = 8200
    to_port   = 8200
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
