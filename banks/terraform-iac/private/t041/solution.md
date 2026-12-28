```bash
grep -n 'LEGACY_DRIFT_T041' /opt/terraform/vars/enable_https.tf
sed -i 's|LEGACY_DRIFT_T041|variable "enable_https"|g' /opt/terraform/vars/enable_https.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/enable_https.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/enable_https.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T041`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
