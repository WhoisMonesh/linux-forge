```bash
grep -n 'LEGACY_DRIFT_T051' /opt/terraform/vars/app_port.tf
sed -i 's|LEGACY_DRIFT_T051|variable "app_port"|g' /opt/terraform/vars/app_port.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/app_port.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/app_port.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T051`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
