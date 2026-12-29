```bash
grep -n 'resource "aws_instance" "deprecated_old"' /opt/terraform/resources/aws_instance_web.tf
sed -i 's|resource "aws_instance" "deprecated_old"|resource "aws_instance" "web"|g' /opt/terraform/resources/aws_instance_web.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_instance_web.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_instance_web.tf` contained a drifted/misconfigured value (`resource "aws_instance" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
