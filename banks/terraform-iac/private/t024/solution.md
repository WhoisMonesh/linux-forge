```bash
grep -n 'resource "aws_cloudwatch_log_group" "deprecated_old"' /opt/terraform/resources/aws_cloudwatch_log_group_app.tf
sed -i 's|resource "aws_cloudwatch_log_group" "deprecated_old"|resource "aws_cloudwatch_log_group" "app"|g' /opt/terraform/resources/aws_cloudwatch_log_group_app.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_cloudwatch_log_group_app.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_cloudwatch_log_group_app.tf` contained a drifted/misconfigured value (`resource "aws_cloudwatch_log_group" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
