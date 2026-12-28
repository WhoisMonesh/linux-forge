```bash
grep -n 'LEGACY_DRIFT_SE229' /etc/apparmor.d/local/git
sed -i 's|LEGACY_DRIFT_SE229|/usr/local/bin/git|g' /etc/apparmor.d/local/git
cat /etc/apparmor.d/local/git
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/git` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
