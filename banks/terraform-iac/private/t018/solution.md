```bash
grep -n 'resource "aws_lb_target_group" "deprecated_old"' /opt/terraform/resources/aws_lb_target_group_api.tf
sed -i 's|resource "aws_lb_target_group" "deprecated_old"|resource "aws_lb_target_group" "api"|g' /opt/terraform/resources/aws_lb_target_group_api.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_lb_target_group_api.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_lb_target_group_api.tf` contained a drifted/misconfigured value (`resource "aws_lb_target_group" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
