```bash
grep -n 'LEGACY_DRIFT_FI091' /opt/idp/crossplane/dns.yaml
sed -i 's|LEGACY_DRIFT_FI091|name: dns-db|g' /opt/idp/crossplane/dns.yaml
cat /opt/idp/crossplane/dns.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/dns.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
