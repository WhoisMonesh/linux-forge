```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_prom_scrape.tf
resource "aws_security_group" "sg_prom_scrape" {
  name = "sg_prom_scrape"
  ingress {
    from_port = 9090
    to_port   = 9090
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
