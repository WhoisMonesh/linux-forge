```bash
grep -n 'LEGACY_DRIFT_SE228' /etc/apparmor.d/local/geo
sed -i 's|LEGACY_DRIFT_SE228|/usr/local/bin/geo|g' /etc/apparmor.d/local/geo
cat /etc/apparmor.d/local/geo
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/geo` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
