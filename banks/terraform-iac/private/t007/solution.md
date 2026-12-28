```bash
grep -n 'LEGACY_RESOURCE_t007' /opt/terraform/resources/aws_instance_web.tf
sed -i 's|LEGACY_RESOURCE_t007|resource "aws_instance" "web"|g' /opt/terraform/resources/aws_instance_web.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_instance_web.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_instance_web.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t007`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
