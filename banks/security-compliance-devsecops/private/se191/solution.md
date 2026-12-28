```bash
grep -n 'LEGACY_DRIFT_SE191' /etc/apparmor.d/local/app
sed -i 's|LEGACY_DRIFT_SE191|/usr/local/bin/app|g' /etc/apparmor.d/local/app
cat /etc/apparmor.d/local/app
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/app` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE191`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
