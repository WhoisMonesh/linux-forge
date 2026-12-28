```bash
grep -n 'LEGACY_DRIFT_ED150' /etc/squid/conf.d/cron.conf
sed -i 's|LEGACY_DRIFT_ED150|allow_cron|g' /etc/squid/conf.d/cron.conf
cat /etc/squid/conf.d/cron.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/cron.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED150`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
