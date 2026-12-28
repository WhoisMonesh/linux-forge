```bash
grep -n 'LEGACY_DRIFT_ED065' /etc/dovecot/conf.d/90-alert.conf
sed -i 's|LEGACY_DRIFT_ED065|namespace alert|g' /etc/dovecot/conf.d/90-alert.conf
cat /etc/dovecot/conf.d/90-alert.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-alert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
