```bash
grep -n 'LEGACY_DRIFT_ED129' /etc/squid/conf.d/app.conf
sed -i 's|LEGACY_DRIFT_ED129|allow_app|g' /etc/squid/conf.d/app.conf
cat /etc/squid/conf.d/app.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/app.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
