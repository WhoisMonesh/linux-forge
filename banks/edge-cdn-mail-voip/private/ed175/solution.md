```bash
grep -n 'LEGACY_DRIFT_ED175' /etc/squid/conf.d/idx.conf
sed -i 's|LEGACY_DRIFT_ED175|allow_idx|g' /etc/squid/conf.d/idx.conf
cat /etc/squid/conf.d/idx.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/idx.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED175`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
