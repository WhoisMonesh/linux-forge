```bash
grep -n 'resource "aws_nat_gateway" "legacy_vpc_v1"' /opt/terraform/resources/aws_nat_gateway_nat.tf
sed -i 's|resource "aws_nat_gateway" "legacy_vpc_v1"|resource "aws_nat_gateway" "nat"|g' /opt/terraform/resources/aws_nat_gateway_nat.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_nat_gateway_nat.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_nat_gateway_nat.tf` contained a drifted/misconfigured value (`resource "aws_nat_gateway" "legacy_vpc_v1"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
