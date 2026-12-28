```bash
grep -n 'LEGACY_DRIFT_SE222' /etc/apparmor.d/local/file
sed -i 's|LEGACY_DRIFT_SE222|/usr/local/bin/file|g' /etc/apparmor.d/local/file
cat /etc/apparmor.d/local/file
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/file` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
