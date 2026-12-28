```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_minio_9000.tf
resource "aws_security_group" "sg_minio_9000" {
  name = "sg_minio_9000"
  ingress {
    from_port = 9000
    to_port   = 9000
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
