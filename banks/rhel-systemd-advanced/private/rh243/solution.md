```bash
grep -n 'LEGACY_DRIFT_RH243' /etc/tmpfiles.d/kiosk.conf
sed -i 's|LEGACY_DRIFT_RH243|/run/kiosk|g' /etc/tmpfiles.d/kiosk.conf
cat /etc/tmpfiles.d/kiosk.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/kiosk.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
