```bash
grep -n 'resource "aws_autoscaling_group" "legacy_vpc_v1"' /opt/terraform/resources/aws_autoscaling_group_web.tf
sed -i 's|resource "aws_autoscaling_group" "legacy_vpc_v1"|resource "aws_autoscaling_group" "web"|g' /opt/terraform/resources/aws_autoscaling_group_web.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_autoscaling_group_web.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_autoscaling_group_web.tf` contained a drifted/misconfigured value (`resource "aws_autoscaling_group" "legacy_vpc_v1"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
