```bash
grep -n 'resource "aws_internet_gateway" "legacy_vpc_v1"' /opt/terraform/resources/aws_internet_gateway_igw.tf
sed -i 's|resource "aws_internet_gateway" "legacy_vpc_v1"|resource "aws_internet_gateway" "igw"|g' /opt/terraform/resources/aws_internet_gateway_igw.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_internet_gateway_igw.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_internet_gateway_igw.tf` contained a drifted/misconfigured value (`resource "aws_internet_gateway" "legacy_vpc_v1"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
