```bash
grep -n 'LEGACY_RESOURCE_t009' /opt/terraform/resources/aws_s3_bucket_assets.tf
sed -i 's|LEGACY_RESOURCE_t009|resource "aws_s3_bucket" "assets"|g' /opt/terraform/resources/aws_s3_bucket_assets.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_s3_bucket_assets.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_s3_bucket_assets.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
