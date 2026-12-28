```bash
grep -n 'LEGACY_DRIFT_IA305' /etc/pam.d/custom-kiosk
sed -i 's|LEGACY_DRIFT_IA305|service: kiosk|g' /etc/pam.d/custom-kiosk
cat /etc/pam.d/custom-kiosk
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-kiosk` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA305`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
