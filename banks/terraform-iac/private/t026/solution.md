```bash
grep -n 'LEGACY_RESOURCE_t026' /opt/terraform/resources/aws_launch_template_app.tf
sed -i 's|LEGACY_RESOURCE_t026|resource "aws_launch_template" "app"|g' /opt/terraform/resources/aws_launch_template_app.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_launch_template_app.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_launch_template_app.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
