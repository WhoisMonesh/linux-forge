```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/multi_az.tf
sed -i 's|variable "legacy_region_var"|variable "multi_az"|g' /opt/terraform/vars/multi_az.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/multi_az.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/multi_az.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
