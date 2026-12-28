```bash
grep -n 'LEGACY_DRIFT_SE219' /etc/apparmor.d/local/evt
sed -i 's|LEGACY_DRIFT_SE219|/usr/local/bin/evt|g' /etc/apparmor.d/local/evt
cat /etc/apparmor.d/local/evt
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/evt` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE219`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
