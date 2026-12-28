```bash
grep -n 'LEGACY_DRIFT_RH125' /etc/systemd/system/app-acct.slice
sed -i 's|LEGACY_DRIFT_RH125|Description=Slice acct|g' /etc/systemd/system/app-acct.slice
cat /etc/systemd/system/app-acct.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-acct.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH125`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
