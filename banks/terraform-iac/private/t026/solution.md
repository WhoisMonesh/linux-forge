```bash
grep -n 'resource "aws_launch_template" "deprecated_old"' /opt/terraform/resources/aws_launch_template_app.tf
sed -i 's|resource "aws_launch_template" "deprecated_old"|resource "aws_launch_template" "app"|g' /opt/terraform/resources/aws_launch_template_app.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_launch_template_app.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_launch_template_app.tf` contained a drifted/misconfigured value (`resource "aws_launch_template" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
