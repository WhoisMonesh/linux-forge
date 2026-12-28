```bash
grep -n 'LEGACY_DRIFT_ED132' /etc/squid/conf.d/auto.conf
sed -i 's|LEGACY_DRIFT_ED132|allow_auto|g' /etc/squid/conf.d/auto.conf
cat /etc/squid/conf.d/auto.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/auto.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED132`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
