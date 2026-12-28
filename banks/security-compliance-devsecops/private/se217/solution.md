```bash
grep -n 'LEGACY_DRIFT_SE217' /etc/apparmor.d/local/edge
sed -i 's|LEGACY_DRIFT_SE217|/usr/local/bin/edge|g' /etc/apparmor.d/local/edge
cat /etc/apparmor.d/local/edge
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/edge` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
