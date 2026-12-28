```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_kafka_priv.tf
resource "aws_security_group" "sg_kafka_priv" {
  name = "sg_kafka_priv"
  ingress {
    from_port = 9092
    to_port   = 9092
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
