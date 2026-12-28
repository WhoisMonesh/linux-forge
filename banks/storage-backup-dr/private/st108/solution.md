```bash
grep -n 'LEGACY_DRIFT_ST108' /etc/mdadm/conf.d/gw.conf
sed -i 's|LEGACY_DRIFT_ST108|/dev/md/gw|g' /etc/mdadm/conf.d/gw.conf
cat /etc/mdadm/conf.d/gw.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/gw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
