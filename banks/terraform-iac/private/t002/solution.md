```bash
grep -n 'LEGACY_RESOURCE_t002' /opt/terraform/resources/aws_subnet_public_a.tf
sed -i 's|LEGACY_RESOURCE_t002|resource "aws_subnet" "public_a"|g' /opt/terraform/resources/aws_subnet_public_a.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_subnet_public_a.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_subnet_public_a.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t002`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
