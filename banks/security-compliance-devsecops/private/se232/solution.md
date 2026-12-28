```bash
grep -n 'LEGACY_DRIFT_SE232' /etc/apparmor.d/local/gw
sed -i 's|LEGACY_DRIFT_SE232|/usr/local/bin/gw|g' /etc/apparmor.d/local/gw
cat /etc/apparmor.d/local/gw
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/gw` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE232`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
