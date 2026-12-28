```bash
grep -n 'LEGACY_DRIFT_ED134' /etc/squid/conf.d/batch.conf
sed -i 's|LEGACY_DRIFT_ED134|allow_batch|g' /etc/squid/conf.d/batch.conf
cat /etc/squid/conf.d/batch.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/batch.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
