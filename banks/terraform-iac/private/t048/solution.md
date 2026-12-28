```bash
grep -n 'LEGACY_DRIFT_T048' /opt/terraform/vars/owner_team.tf
sed -i 's|LEGACY_DRIFT_T048|variable "owner_team"|g' /opt/terraform/vars/owner_team.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/owner_team.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/owner_team.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
