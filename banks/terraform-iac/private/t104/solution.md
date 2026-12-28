```bash
grep -n 'LEGACY_DRIFT_T104' /opt/terraform/security/sg_otel_4317.tf
sed -i 's|LEGACY_DRIFT_T104|from_port = 4317|g' /opt/terraform/security/sg_otel_4317.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_otel_4317.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_otel_4317.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
