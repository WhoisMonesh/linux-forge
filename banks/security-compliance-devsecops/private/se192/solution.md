```bash
grep -n 'LEGACY_DRIFT_SE192' /etc/apparmor.d/local/arch
sed -i 's|LEGACY_DRIFT_SE192|/usr/local/bin/arch|g' /etc/apparmor.d/local/arch
cat /etc/apparmor.d/local/arch
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/arch` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
