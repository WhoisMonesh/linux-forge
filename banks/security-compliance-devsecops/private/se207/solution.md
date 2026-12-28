```bash
grep -n 'LEGACY_DRIFT_SE207' /etc/apparmor.d/local/ci
sed -i 's|LEGACY_DRIFT_SE207|/usr/local/bin/ci|g' /etc/apparmor.d/local/ci
cat /etc/apparmor.d/local/ci
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/ci` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
