```bash
grep -n 'LEGACY_DRIFT_ED057' /etc/postfix/maps/kiosk.cf
sed -i 's|LEGACY_DRIFT_ED057|kiosk.corp.internal|g' /etc/postfix/maps/kiosk.cf
cat /etc/postfix/maps/kiosk.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/kiosk.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
