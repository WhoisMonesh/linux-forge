```bash
grep -n 'LEGACY_DRIFT_T108' /opt/terraform/security/sg_rabbit_5672.tf
sed -i 's|LEGACY_DRIFT_T108|from_port = 5672|g' /opt/terraform/security/sg_rabbit_5672.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_rabbit_5672.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_rabbit_5672.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
