```bash
grep -n 'LEGACY_RESOURCE_t025' /opt/terraform/resources/aws_autoscaling_group_web.tf
sed -i 's|LEGACY_RESOURCE_t025|resource "aws_autoscaling_group" "web"|g' /opt/terraform/resources/aws_autoscaling_group_web.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_autoscaling_group_web.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_autoscaling_group_web.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
