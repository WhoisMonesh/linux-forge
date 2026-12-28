```bash
grep -n 'LEGACY_RESOURCE_t003' /opt/terraform/resources/aws_subnet_private_a.tf
sed -i 's|LEGACY_RESOURCE_t003|resource "aws_subnet" "private_a"|g' /opt/terraform/resources/aws_subnet_private_a.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_subnet_private_a.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_subnet_private_a.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t003`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
