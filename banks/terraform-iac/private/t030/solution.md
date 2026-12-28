```bash
grep -n 'LEGACY_RESOURCE_t030' /opt/terraform/resources/aws_secretsmanager_secret_db.tf
sed -i 's|LEGACY_RESOURCE_t030|resource "aws_secretsmanager_secret" "db"|g' /opt/terraform/resources/aws_secretsmanager_secret_db.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_secretsmanager_secret_db.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_secretsmanager_secret_db.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
