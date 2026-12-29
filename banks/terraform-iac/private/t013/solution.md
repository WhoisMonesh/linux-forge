```bash
grep -n 'resource "aws_db_instance" "deprecated_old"' /opt/terraform/resources/aws_db_instance_postgres.tf
sed -i 's|resource "aws_db_instance" "deprecated_old"|resource "aws_db_instance" "postgres"|g' /opt/terraform/resources/aws_db_instance_postgres.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_db_instance_postgres.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_db_instance_postgres.tf` contained a drifted/misconfigured value (`resource "aws_db_instance" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
