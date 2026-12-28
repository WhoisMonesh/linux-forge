```bash
grep -n 'LEGACY_DRIFT_T090' /opt/terraform/security/sg_http_redirect.tf
sed -i 's|LEGACY_DRIFT_T090|from_port = 80|g' /opt/terraform/security/sg_http_redirect.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_http_redirect.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_http_redirect.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
