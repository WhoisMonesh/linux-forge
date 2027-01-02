```bash
grep -n 'legacy_backend_block' /opt/terraform/security/sg_http_redirect.tf
sed -i 's|legacy_backend_block|from_port = 80|g' /opt/terraform/security/sg_http_redirect.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_http_redirect.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_http_redirect.tf` contained a drifted/misconfigured value (`legacy_backend_block`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
