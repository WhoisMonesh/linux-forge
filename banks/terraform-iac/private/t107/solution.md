```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_elastic_9200.tf
resource "aws_security_group" "sg_elastic_9200" {
  name = "sg_elastic_9200"
  ingress {
    from_port = 9200
    to_port   = 9200
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
