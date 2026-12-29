```bash
grep -n 'resource "aws_kms_key" "deprecated_old"' /opt/terraform/resources/aws_kms_key_data.tf
sed -i 's|resource "aws_kms_key" "deprecated_old"|resource "aws_kms_key" "data"|g' /opt/terraform/resources/aws_kms_key_data.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_kms_key_data.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_kms_key_data.tf` contained a drifted/misconfigured value (`resource "aws_kms_key" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
