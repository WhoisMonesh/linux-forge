```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_iam_role_ci_deploy.tf
resource "aws_iam_role" "ci_deploy" {
  name = "ci-deploy-role"
}
EOF
```
