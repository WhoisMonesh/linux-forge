```bash
grep -n 'LEGACY_DRIFT_ED180' /etc/squid/conf.d/key.conf
sed -i 's|LEGACY_DRIFT_ED180|allow_key|g' /etc/squid/conf.d/key.conf
cat /etc/squid/conf.d/key.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/key.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED180`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
