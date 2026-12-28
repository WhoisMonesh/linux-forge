```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_grafana_ui.tf
resource "aws_security_group" "sg_grafana_ui" {
  name = "sg_grafana_ui"
  ingress {
    from_port = 3000
    to_port   = 3000
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
