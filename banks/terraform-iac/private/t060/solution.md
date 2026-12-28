```bash
grep -n 'LEGACY_DRIFT_T060' /opt/terraform/vars/spot_enabled.tf
sed -i 's|LEGACY_DRIFT_T060|variable "spot_enabled"|g' /opt/terraform/vars/spot_enabled.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/spot_enabled.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/spot_enabled.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
