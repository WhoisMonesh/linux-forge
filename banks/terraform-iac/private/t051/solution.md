```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/app_port.tf
sed -i 's|variable "legacy_region_var"|variable "app_port"|g' /opt/terraform/vars/app_port.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/app_port.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/app_port.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
