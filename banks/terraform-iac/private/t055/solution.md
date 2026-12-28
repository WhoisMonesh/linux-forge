```bash
grep -n 'LEGACY_DRIFT_T055' /opt/terraform/vars/kms_rotation.tf
sed -i 's|LEGACY_DRIFT_T055|variable "kms_rotation"|g' /opt/terraform/vars/kms_rotation.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/kms_rotation.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/kms_rotation.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
