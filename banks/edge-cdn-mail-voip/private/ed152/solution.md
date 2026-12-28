```bash
grep -n 'LEGACY_DRIFT_ED152' /etc/squid/conf.d/db.conf
sed -i 's|LEGACY_DRIFT_ED152|allow_db|g' /etc/squid/conf.d/db.conf
cat /etc/squid/conf.d/db.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/db.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
