```bash
grep -n 'LEGACY_DRIFT_ST111' /etc/mdadm/conf.d/hr.conf
sed -i 's|LEGACY_DRIFT_ST111|/dev/md/hr|g' /etc/mdadm/conf.d/hr.conf
cat /etc/mdadm/conf.d/hr.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/hr.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST111`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
