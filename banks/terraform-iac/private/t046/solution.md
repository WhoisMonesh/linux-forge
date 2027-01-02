```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/log_retention_days.tf
sed -i 's|variable "legacy_region_var"|variable "log_retention_days"|g' /opt/terraform/vars/log_retention_days.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/log_retention_days.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/log_retention_days.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
