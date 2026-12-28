```bash
grep -n 'LEGACY_DRIFT_SE215' /etc/kong/routes/dns.yaml
sed -i 's|LEGACY_DRIFT_SE215|name: dns-svc|g' /etc/kong/routes/dns.yaml
cat /etc/kong/routes/dns.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/dns.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
