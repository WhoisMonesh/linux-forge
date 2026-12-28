```bash
grep -n 'LEGACY_DRIFT_ED151' /etc/squid/conf.d/data.conf
sed -i 's|LEGACY_DRIFT_ED151|allow_data|g' /etc/squid/conf.d/data.conf
cat /etc/squid/conf.d/data.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/data.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED151`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
