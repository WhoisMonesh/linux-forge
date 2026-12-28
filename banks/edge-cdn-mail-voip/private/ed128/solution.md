```bash
grep -n 'LEGACY_DRIFT_ED128' /etc/squid/conf.d/api.conf
sed -i 's|LEGACY_DRIFT_ED128|allow_api|g' /etc/squid/conf.d/api.conf
cat /etc/squid/conf.d/api.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/api.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED128`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
