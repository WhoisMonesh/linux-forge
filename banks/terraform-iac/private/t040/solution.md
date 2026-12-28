```bash
grep -n 'LEGACY_DRIFT_T040' /opt/terraform/vars/enable_nat.tf
sed -i 's|LEGACY_DRIFT_T040|variable "enable_nat"|g' /opt/terraform/vars/enable_nat.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/enable_nat.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/enable_nat.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
