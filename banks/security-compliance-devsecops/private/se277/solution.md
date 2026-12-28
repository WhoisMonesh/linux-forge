```bash
grep -n 'LEGACY_DRIFT_SE277' /etc/vault/policies/dns.hcl
sed -i 's|LEGACY_DRIFT_SE277|secret/data/dns/*|g' /etc/vault/policies/dns.hcl
cat /etc/vault/policies/dns.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/dns.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
