```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_consul_mesh.tf
resource "aws_security_group" "sg_consul_mesh" {
  name = "sg_consul_mesh"
  ingress {
    from_port = 8500
    to_port   = 8500
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
