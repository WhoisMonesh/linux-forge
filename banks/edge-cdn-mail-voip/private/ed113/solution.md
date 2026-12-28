```bash
grep -n 'LEGACY_DRIFT_ED113' /etc/dovecot/conf.d/90-idx.conf
sed -i 's|LEGACY_DRIFT_ED113|namespace idx|g' /etc/dovecot/conf.d/90-idx.conf
cat /etc/dovecot/conf.d/90-idx.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-idx.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
