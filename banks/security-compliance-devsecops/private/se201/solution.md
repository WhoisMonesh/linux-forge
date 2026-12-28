```bash
grep -n 'LEGACY_DRIFT_SE201' /etc/apparmor.d/local/cache
sed -i 's|LEGACY_DRIFT_SE201|/usr/local/bin/cache|g' /etc/apparmor.d/local/cache
cat /etc/apparmor.d/local/cache
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/cache` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
