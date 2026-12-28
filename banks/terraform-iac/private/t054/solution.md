```bash
grep -n 'LEGACY_DRIFT_T054' /opt/terraform/vars/multi_az.tf
sed -i 's|LEGACY_DRIFT_T054|variable "multi_az"|g' /opt/terraform/vars/multi_az.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/multi_az.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/multi_az.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
