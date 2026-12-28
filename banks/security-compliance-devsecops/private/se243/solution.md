```bash
grep -n 'LEGACY_DRIFT_SE243' /etc/apparmor.d/local/kiosk
sed -i 's|LEGACY_DRIFT_SE243|/usr/local/bin/kiosk|g' /etc/apparmor.d/local/kiosk
cat /etc/apparmor.d/local/kiosk
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/kiosk` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
