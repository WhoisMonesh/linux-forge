```bash
grep -n 'resource "aws_dynamodb_table" "deprecated_old"' /opt/terraform/resources/aws_dynamodb_table_locks.tf
sed -i 's|resource "aws_dynamodb_table" "deprecated_old"|resource "aws_dynamodb_table" "locks"|g' /opt/terraform/resources/aws_dynamodb_table_locks.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_dynamodb_table_locks.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_dynamodb_table_locks.tf` contained a drifted/misconfigured value (`resource "aws_dynamodb_table" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
