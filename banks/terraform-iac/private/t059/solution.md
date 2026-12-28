```bash
grep -n 'LEGACY_DRIFT_T059' /opt/terraform/vars/dns_ttl.tf
sed -i 's|LEGACY_DRIFT_T059|variable "dns_ttl"|g' /opt/terraform/vars/dns_ttl.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/dns_ttl.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/dns_ttl.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
