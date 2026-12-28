```bash
grep -n 'LEGACY_RESOURCE_t024' /opt/terraform/resources/aws_cloudwatch_log_group_app.tf
sed -i 's|LEGACY_RESOURCE_t024|resource "aws_cloudwatch_log_group" "app"|g' /opt/terraform/resources/aws_cloudwatch_log_group_app.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_cloudwatch_log_group_app.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_cloudwatch_log_group_app.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
