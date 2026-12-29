```bash
grep -n 'resource "aws_ecr_repository" "deprecated_old"' /opt/terraform/resources/aws_ecr_repository_api.tf
sed -i 's|resource "aws_ecr_repository" "deprecated_old"|resource "aws_ecr_repository" "api"|g' /opt/terraform/resources/aws_ecr_repository_api.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_ecr_repository_api.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_ecr_repository_api.tf` contained a drifted/misconfigured value (`resource "aws_ecr_repository" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
