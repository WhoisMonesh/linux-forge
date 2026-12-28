```bash
grep -n 'LEGACY_RESOURCE_t020' /opt/terraform/resources/aws_kms_key_data.tf
sed -i 's|LEGACY_RESOURCE_t020|resource "aws_kms_key" "data"|g' /opt/terraform/resources/aws_kms_key_data.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_kms_key_data.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_kms_key_data.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t020`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
