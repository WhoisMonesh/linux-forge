```bash
grep -n 'LEGACY_RESOURCE_t011' /opt/terraform/resources/aws_s3_bucket_tfstate.tf
sed -i 's|LEGACY_RESOURCE_t011|resource "aws_s3_bucket" "tfstate"|g' /opt/terraform/resources/aws_s3_bucket_tfstate.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_s3_bucket_tfstate.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_s3_bucket_tfstate.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
