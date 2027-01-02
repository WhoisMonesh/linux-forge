```bash
grep -n 'resource "aws_instance" "legacy_vpc_v1"' /opt/terraform/resources/aws_instance_bastion.tf
sed -i 's|resource "aws_instance" "legacy_vpc_v1"|resource "aws_instance" "bastion"|g' /opt/terraform/resources/aws_instance_bastion.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_instance_bastion.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_instance_bastion.tf` contained a drifted/misconfigured value (`resource "aws_instance" "legacy_vpc_v1"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
