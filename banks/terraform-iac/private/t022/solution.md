```bash
grep -n 'resource "aws_iam_role" "deprecated_old"' /opt/terraform/resources/aws_iam_role_ci_deploy.tf
sed -i 's|resource "aws_iam_role" "deprecated_old"|resource "aws_iam_role" "ci_deploy"|g' /opt/terraform/resources/aws_iam_role_ci_deploy.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_iam_role_ci_deploy.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_iam_role_ci_deploy.tf` contained a drifted/misconfigured value (`resource "aws_iam_role" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
