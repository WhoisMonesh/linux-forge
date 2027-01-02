```bash
grep -n 'legacy_backend_block' /opt/terraform/security/sg_ntp_123.tf
sed -i 's|legacy_backend_block|from_port = 123|g' /opt/terraform/security/sg_ntp_123.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_ntp_123.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_ntp_123.tf` contained a drifted/misconfigured value (`legacy_backend_block`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
