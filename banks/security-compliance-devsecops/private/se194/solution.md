```bash
grep -n 'LEGACY_DRIFT_SE194' /etc/apparmor.d/local/auto
sed -i 's|LEGACY_DRIFT_SE194|/usr/local/bin/auto|g' /etc/apparmor.d/local/auto
cat /etc/apparmor.d/local/auto
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/auto` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE194`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
