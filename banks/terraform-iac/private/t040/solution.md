```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/enable_nat.tf
sed -i 's|variable "legacy_region_var"|variable "enable_nat"|g' /opt/terraform/vars/enable_nat.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/enable_nat.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/enable_nat.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
