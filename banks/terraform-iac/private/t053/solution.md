```bash
grep -n 'LEGACY_DRIFT_T053' /opt/terraform/vars/backup_window.tf
sed -i 's|LEGACY_DRIFT_T053|variable "backup_window"|g' /opt/terraform/vars/backup_window.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/backup_window.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/backup_window.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T053`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
