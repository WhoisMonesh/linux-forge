```bash
grep -n 'LEGACY_DRIFT_SE195' /etc/apparmor.d/local/bak
sed -i 's|LEGACY_DRIFT_SE195|/usr/local/bin/bak|g' /etc/apparmor.d/local/bak
cat /etc/apparmor.d/local/bak
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/bak` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
