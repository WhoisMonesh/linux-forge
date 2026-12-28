```bash
grep -n 'LEGACY_DRIFT_ED127' /etc/squid/conf.d/alert.conf
sed -i 's|LEGACY_DRIFT_ED127|allow_alert|g' /etc/squid/conf.d/alert.conf
cat /etc/squid/conf.d/alert.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/alert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
