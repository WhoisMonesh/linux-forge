```bash
grep -n 'LEGACY_DRIFT_T109' /opt/terraform/security/sg_dns_53.tf
sed -i 's|LEGACY_DRIFT_T109|from_port = 53|g' /opt/terraform/security/sg_dns_53.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_dns_53.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_dns_53.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T109`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
