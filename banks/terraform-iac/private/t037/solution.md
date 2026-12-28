```bash
grep -n 'LEGACY_DRIFT_T037' /opt/terraform/vars/instance_type.tf
sed -i 's|LEGACY_DRIFT_T037|variable "instance_type"|g' /opt/terraform/vars/instance_type.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/instance_type.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/instance_type.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
