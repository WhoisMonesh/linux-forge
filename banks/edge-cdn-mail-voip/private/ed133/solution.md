```bash
grep -n 'LEGACY_DRIFT_ED133' /etc/squid/conf.d/bak.conf
sed -i 's|LEGACY_DRIFT_ED133|allow_bak|g' /etc/squid/conf.d/bak.conf
cat /etc/squid/conf.d/bak.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/bak.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED133`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
