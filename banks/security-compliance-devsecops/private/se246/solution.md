```bash
grep -n 'LEGACY_DRIFT_SE246' /etc/apparmor.d/local/map
sed -i 's|LEGACY_DRIFT_SE246|/usr/local/bin/map|g' /etc/apparmor.d/local/map
cat /etc/apparmor.d/local/map
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/map` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE246`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
