```bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_eks_api.tf
resource "aws_security_group" "sg_eks_api" {
  name = "sg_eks_api"
  ingress {
    from_port = 6443
    to_port   = 6443
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
```
