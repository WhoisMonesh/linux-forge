```bash
grep -n 'LEGACY_DRIFT_ED182' /etc/squid/conf.d/log.conf
sed -i 's|LEGACY_DRIFT_ED182|allow_log|g' /etc/squid/conf.d/log.conf
cat /etc/squid/conf.d/log.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/log.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED182`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
