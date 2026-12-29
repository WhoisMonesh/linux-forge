```bash
grep -n 'resource "aws_lb" "deprecated_old"' /opt/terraform/resources/aws_lb_alb.tf
sed -i 's|resource "aws_lb" "deprecated_old"|resource "aws_lb" "alb"|g' /opt/terraform/resources/aws_lb_alb.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_lb_alb.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_lb_alb.tf` contained a drifted/misconfigured value (`resource "aws_lb" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
