```bash
grep -n 'LEGACY_DRIFT_SE187' /etc/apparmor.d/local/acct
sed -i 's|LEGACY_DRIFT_SE187|/usr/local/bin/acct|g' /etc/apparmor.d/local/acct
cat /etc/apparmor.d/local/acct
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/acct` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE187`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
