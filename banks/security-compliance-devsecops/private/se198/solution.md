```bash
grep -n 'LEGACY_DRIFT_SE198' /etc/apparmor.d/local/blob
sed -i 's|LEGACY_DRIFT_SE198|/usr/local/bin/blob|g' /etc/apparmor.d/local/blob
cat /etc/apparmor.d/local/blob
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/blob` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
