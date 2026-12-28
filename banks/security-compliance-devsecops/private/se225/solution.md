```bash
grep -n 'LEGACY_DRIFT_SE225' /etc/apparmor.d/local/flow
sed -i 's|LEGACY_DRIFT_SE225|/usr/local/bin/flow|g' /etc/apparmor.d/local/flow
cat /etc/apparmor.d/local/flow
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/flow` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE225`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
