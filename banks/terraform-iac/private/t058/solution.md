```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/waf_enabled.tf
sed -i 's|variable "legacy_region_var"|variable "waf_enabled"|g' /opt/terraform/vars/waf_enabled.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/waf_enabled.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/waf_enabled.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
