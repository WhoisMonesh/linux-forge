```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/db_allocated_gb.tf
sed -i 's|variable "legacy_region_var"|variable "db_allocated_gb"|g' /opt/terraform/vars/db_allocated_gb.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/db_allocated_gb.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/db_allocated_gb.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
