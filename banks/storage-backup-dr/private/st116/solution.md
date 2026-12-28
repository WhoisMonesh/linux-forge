```bash
grep -n 'LEGACY_DRIFT_ST116' /etc/mdadm/conf.d/inv.conf
sed -i 's|LEGACY_DRIFT_ST116|/dev/md/inv|g' /etc/mdadm/conf.d/inv.conf
cat /etc/mdadm/conf.d/inv.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/inv.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
