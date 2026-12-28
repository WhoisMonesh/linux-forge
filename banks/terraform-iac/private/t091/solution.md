```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_ssh_bastion.tf
resource "aws_security_group" "sg_ssh_bastion" {
  name = "sg_ssh_bastion"
  ingress {
    from_port = 22
    to_port   = 22
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
