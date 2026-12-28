```bash
grep -n 'LEGACY_DRIFT_SE208' /etc/apparmor.d/local/cli
sed -i 's|LEGACY_DRIFT_SE208|/usr/local/bin/cli|g' /etc/apparmor.d/local/cli
cat /etc/apparmor.d/local/cli
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/cli` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE208`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
