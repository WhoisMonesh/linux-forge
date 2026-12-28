```bash
grep -n 'LEGACY_DRIFT_ED076' /etc/dovecot/conf.d/90-bus.conf
sed -i 's|LEGACY_DRIFT_ED076|namespace bus|g' /etc/dovecot/conf.d/90-bus.conf
cat /etc/dovecot/conf.d/90-bus.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-bus.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
