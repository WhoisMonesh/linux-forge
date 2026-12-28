```bash
grep -n 'LEGACY_DRIFT_T043' /opt/terraform/vars/db_allocated_gb.tf
sed -i 's|LEGACY_DRIFT_T043|variable "db_allocated_gb"|g' /opt/terraform/vars/db_allocated_gb.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/db_allocated_gb.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/db_allocated_gb.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T043`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
