```bash
grep -n 'legacy_backend_block' /opt/terraform/security/sg_https_only.tf
sed -i 's|legacy_backend_block|from_port = 443|g' /opt/terraform/security/sg_https_only.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_https_only.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_https_only.tf` contained a drifted/misconfigured value (`legacy_backend_block`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
