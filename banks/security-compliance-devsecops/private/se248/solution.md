```bash
grep -n 'LEGACY_DRIFT_SE248' /etc/apparmor.d/local/meta
sed -i 's|LEGACY_DRIFT_SE248|/usr/local/bin/meta|g' /etc/apparmor.d/local/meta
cat /etc/apparmor.d/local/meta
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/meta` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
