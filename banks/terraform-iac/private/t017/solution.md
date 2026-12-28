```bash
grep -n 'LEGACY_RESOURCE_t017' /opt/terraform/resources/aws_lb_alb.tf
sed -i 's|LEGACY_RESOURCE_t017|resource "aws_lb" "alb"|g' /opt/terraform/resources/aws_lb_alb.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_lb_alb.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_lb_alb.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t017`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
