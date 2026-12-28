```bash
grep -n 'LEGACY_DRIFT_T102' /opt/terraform/security/sg_app_8080.tf
sed -i 's|LEGACY_DRIFT_T102|from_port = 8080|g' /opt/terraform/security/sg_app_8080.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_app_8080.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_app_8080.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
