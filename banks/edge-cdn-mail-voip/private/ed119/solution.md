```bash
grep -n 'LEGACY_DRIFT_ED119' /etc/dovecot/conf.d/90-kiosk.conf
sed -i 's|LEGACY_DRIFT_ED119|namespace kiosk|g' /etc/dovecot/conf.d/90-kiosk.conf
cat /etc/dovecot/conf.d/90-kiosk.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-kiosk.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED119`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
