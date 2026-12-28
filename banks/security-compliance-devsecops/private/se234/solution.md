```bash
grep -n 'LEGACY_DRIFT_SE234' /etc/apparmor.d/local/hook
sed -i 's|LEGACY_DRIFT_SE234|/usr/local/bin/hook|g' /etc/apparmor.d/local/hook
cat /etc/apparmor.d/local/hook
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/hook` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
