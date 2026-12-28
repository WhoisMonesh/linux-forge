```bash
grep -n 'LEGACY_DRIFT_SE242' /etc/apparmor.d/local/key
sed -i 's|LEGACY_DRIFT_SE242|/usr/local/bin/key|g' /etc/apparmor.d/local/key
cat /etc/apparmor.d/local/key
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/key` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
