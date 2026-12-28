```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_ecr_repository_api.tf
resource "aws_ecr_repository" "api" {
  name = "backend-api"
}
EOF
```
