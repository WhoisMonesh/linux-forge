```bash
grep -n 'LEGACY_RESOURCE_t018' /opt/terraform/resources/aws_lb_target_group_api.tf
sed -i 's|LEGACY_RESOURCE_t018|resource "aws_lb_target_group" "api"|g' /opt/terraform/resources/aws_lb_target_group_api.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_lb_target_group_api.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_lb_target_group_api.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
