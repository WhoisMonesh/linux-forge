```bash
grep -n 'LEGACY_DRIFT_ST094' /etc/mdadm/conf.d/etl.conf
sed -i 's|LEGACY_DRIFT_ST094|/dev/md/etl|g' /etc/mdadm/conf.d/etl.conf
cat /etc/mdadm/conf.d/etl.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/etl.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
