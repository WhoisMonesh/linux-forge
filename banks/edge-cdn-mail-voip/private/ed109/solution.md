```bash
grep -n 'LEGACY_DRIFT_ED109' /etc/dovecot/conf.d/90-ha.conf
sed -i 's|LEGACY_DRIFT_ED109|namespace ha|g' /etc/dovecot/conf.d/90-ha.conf
cat /etc/dovecot/conf.d/90-ha.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-ha.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED109`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
