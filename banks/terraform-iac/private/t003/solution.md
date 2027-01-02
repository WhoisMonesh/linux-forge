```bash
grep -n 'resource "aws_subnet" "legacy_vpc_v1"' /opt/terraform/resources/aws_subnet_private_a.tf
sed -i 's|resource "aws_subnet" "legacy_vpc_v1"|resource "aws_subnet" "private_a"|g' /opt/terraform/resources/aws_subnet_private_a.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_subnet_private_a.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_subnet_private_a.tf` contained a drifted/misconfigured value (`resource "aws_subnet" "legacy_vpc_v1"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
