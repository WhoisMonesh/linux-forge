```bash
grep -n 'LEGACY_DRIFT_SE197' /etc/apparmor.d/local/bill
sed -i 's|LEGACY_DRIFT_SE197|/usr/local/bin/bill|g' /etc/apparmor.d/local/bill
cat /etc/apparmor.d/local/bill
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/bill` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE197`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
