```bash
grep -n 'LEGACY_DRIFT_SE206' /etc/apparmor.d/local/chat
sed -i 's|LEGACY_DRIFT_SE206|/usr/local/bin/chat|g' /etc/apparmor.d/local/chat
cat /etc/apparmor.d/local/chat
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/chat` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
