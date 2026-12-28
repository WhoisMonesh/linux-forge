```bash
grep -n 'LEGACY_DRIFT_SE220' /etc/apparmor.d/local/exp
sed -i 's|LEGACY_DRIFT_SE220|/usr/local/bin/exp|g' /etc/apparmor.d/local/exp
cat /etc/apparmor.d/local/exp
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/exp` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE220`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
