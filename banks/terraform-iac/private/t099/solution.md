```bash
grep -n 'LEGACY_DRIFT_T099' /opt/terraform/security/sg_loki_push.tf
sed -i 's|LEGACY_DRIFT_T099|from_port = 3100|g' /opt/terraform/security/sg_loki_push.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_loki_push.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_loki_push.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
