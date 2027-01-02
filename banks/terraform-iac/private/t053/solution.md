```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/backup_window.tf
sed -i 's|variable "legacy_region_var"|variable "backup_window"|g' /opt/terraform/vars/backup_window.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/backup_window.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/backup_window.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
