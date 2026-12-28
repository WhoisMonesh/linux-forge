```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_redis_priv.tf
resource "aws_security_group" "sg_redis_priv" {
  name = "sg_redis_priv"
  ingress {
    from_port = 6379
    to_port   = 6379
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
