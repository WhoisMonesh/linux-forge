```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_instance_bastion.tf
resource "aws_instance" "bastion" {
  instance_type = "t3.micro"
}
EOF
```
