```bash
grep -n 'resource "aws_s3_bucket" "deprecated_old"' /opt/terraform/resources/aws_s3_bucket_logs.tf
sed -i 's|resource "aws_s3_bucket" "deprecated_old"|resource "aws_s3_bucket" "logs"|g' /opt/terraform/resources/aws_s3_bucket_logs.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_s3_bucket_logs.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_s3_bucket_logs.tf` contained a drifted/misconfigured value (`resource "aws_s3_bucket" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
