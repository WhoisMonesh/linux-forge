```bash
grep -n 'LEGACY_DRIFT_IA119' /etc/krb5.conf.d/kiosk.conf
sed -i 's|LEGACY_DRIFT_IA119|KIOSK.INTERNAL|g' /etc/krb5.conf.d/kiosk.conf
cat /etc/krb5.conf.d/kiosk.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/kiosk.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA119`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
