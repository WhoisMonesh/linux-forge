```bash
grep -n 'LEGACY_DRIFT_SE224' /etc/apparmor.d/local/flag
sed -i 's|LEGACY_DRIFT_SE224|/usr/local/bin/flag|g' /etc/apparmor.d/local/flag
cat /etc/apparmor.d/local/flag
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/flag` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE224`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
