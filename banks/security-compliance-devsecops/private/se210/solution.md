```bash
grep -n 'LEGACY_DRIFT_SE210' /etc/apparmor.d/local/core
sed -i 's|LEGACY_DRIFT_SE210|/usr/local/bin/core|g' /etc/apparmor.d/local/core
cat /etc/apparmor.d/local/core
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/core` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
