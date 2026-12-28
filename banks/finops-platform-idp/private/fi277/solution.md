```bash
grep -n 'LEGACY_DRIFT_FI277' /opt/idp/finops/dns.yaml
sed -i 's|LEGACY_DRIFT_FI277|team: dns|g' /opt/idp/finops/dns.yaml
cat /opt/idp/finops/dns.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/dns.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
