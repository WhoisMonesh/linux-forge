```bash
grep -n 'LEGACY_DRIFT_ED071' /etc/dovecot/conf.d/90-bak.conf
sed -i 's|LEGACY_DRIFT_ED071|namespace bak|g' /etc/dovecot/conf.d/90-bak.conf
cat /etc/dovecot/conf.d/90-bak.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-bak.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
