```bash
grep -n 'LEGACY_DRIFT_ED097' /etc/dovecot/conf.d/90-fed.conf
sed -i 's|LEGACY_DRIFT_ED097|namespace fed|g' /etc/dovecot/conf.d/90-fed.conf
cat /etc/dovecot/conf.d/90-fed.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-fed.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
