```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/aws_region.tf
sed -i 's|variable "legacy_region_var"|variable "aws_region"|g' /opt/terraform/vars/aws_region.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/aws_region.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/aws_region.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
