```bash
grep -n 'LEGACY_DRIFT_ST073' /etc/mdadm/conf.d/bill.conf
sed -i 's|LEGACY_DRIFT_ST073|/dev/md/bill|g' /etc/mdadm/conf.d/bill.conf
cat /etc/mdadm/conf.d/bill.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/bill.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
