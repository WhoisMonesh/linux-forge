```bash
grep -n 'LEGACY_DRIFT_ED143' /etc/squid/conf.d/cert.conf
sed -i 's|LEGACY_DRIFT_ED143|allow_cert|g' /etc/squid/conf.d/cert.conf
cat /etc/squid/conf.d/cert.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/cert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
