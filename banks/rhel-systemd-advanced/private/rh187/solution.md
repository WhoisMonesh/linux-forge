```bash
grep -n 'LEGACY_DRIFT_RH187' /etc/tmpfiles.d/acct.conf
sed -i 's|LEGACY_DRIFT_RH187|/run/acct|g' /etc/tmpfiles.d/acct.conf
cat /etc/tmpfiles.d/acct.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/acct.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH187`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
