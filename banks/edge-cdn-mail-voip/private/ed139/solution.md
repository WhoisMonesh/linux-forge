```bash
grep -n 'LEGACY_DRIFT_ED139' /etc/squid/conf.d/cache.conf
sed -i 's|LEGACY_DRIFT_ED139|allow_cache|g' /etc/squid/conf.d/cache.conf
cat /etc/squid/conf.d/cache.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/cache.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED139`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
