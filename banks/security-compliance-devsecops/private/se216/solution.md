```bash
grep -n 'LEGACY_DRIFT_SE216' /etc/apparmor.d/local/docs
sed -i 's|LEGACY_DRIFT_SE216|/usr/local/bin/docs|g' /etc/apparmor.d/local/docs
cat /etc/apparmor.d/local/docs
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/docs` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
