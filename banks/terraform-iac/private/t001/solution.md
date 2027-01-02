```bash
grep -n 'resource "aws_vpc" "legacy_vpc_v1"' /opt/terraform/resources/aws_vpc_main.tf
sed -i 's|resource "aws_vpc" "legacy_vpc_v1"|resource "aws_vpc" "main"|g' /opt/terraform/resources/aws_vpc_main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_vpc_main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_vpc_main.tf` contained a drifted/misconfigured value (`resource "aws_vpc" "legacy_vpc_v1"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
