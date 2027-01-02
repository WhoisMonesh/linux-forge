```bash
grep -n 'resource "aws_secretsmanager_secret" "legacy_vpc_v1"' /opt/terraform/resources/aws_secretsmanager_secret_db.tf
sed -i 's|resource "aws_secretsmanager_secret" "legacy_vpc_v1"|resource "aws_secretsmanager_secret" "db"|g' /opt/terraform/resources/aws_secretsmanager_secret_db.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_secretsmanager_secret_db.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_secretsmanager_secret_db.tf` contained a drifted/misconfigured value (`resource "aws_secretsmanager_secret" "legacy_vpc_v1"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
