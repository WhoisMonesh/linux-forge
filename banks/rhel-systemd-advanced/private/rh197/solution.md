```bash
grep -n 'LEGACY_DRIFT_RH197' /etc/tmpfiles.d/bill.conf
sed -i 's|LEGACY_DRIFT_RH197|/run/bill|g' /etc/tmpfiles.d/bill.conf
cat /etc/tmpfiles.d/bill.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/bill.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH197`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
