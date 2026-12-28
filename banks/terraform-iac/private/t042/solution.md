```bash
grep -n 'LEGACY_DRIFT_T042' /opt/terraform/vars/db_engine_version.tf
sed -i 's|LEGACY_DRIFT_T042|variable "db_engine_version"|g' /opt/terraform/vars/db_engine_version.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/db_engine_version.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/db_engine_version.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
