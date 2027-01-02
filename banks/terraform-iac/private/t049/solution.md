```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/cost_center.tf
sed -i 's|variable "legacy_region_var"|variable "cost_center"|g' /opt/terraform/vars/cost_center.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/cost_center.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/cost_center.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
