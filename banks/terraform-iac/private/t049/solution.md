```bash
grep -n 'LEGACY_DRIFT_T049' /opt/terraform/vars/cost_center.tf
sed -i 's|LEGACY_DRIFT_T049|variable "cost_center"|g' /opt/terraform/vars/cost_center.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/cost_center.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/cost_center.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
