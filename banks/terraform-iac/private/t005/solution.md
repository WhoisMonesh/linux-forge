```bash
grep -n 'LEGACY_RESOURCE_t005' /opt/terraform/resources/aws_nat_gateway_nat.tf
sed -i 's|LEGACY_RESOURCE_t005|resource "aws_nat_gateway" "nat"|g' /opt/terraform/resources/aws_nat_gateway_nat.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_nat_gateway_nat.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_nat_gateway_nat.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
