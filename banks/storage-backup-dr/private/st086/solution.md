```bash
grep -n 'LEGACY_DRIFT_ST086' /etc/mdadm/conf.d/core.conf
sed -i 's|LEGACY_DRIFT_ST086|/dev/md/core|g' /etc/mdadm/conf.d/core.conf
cat /etc/mdadm/conf.d/core.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/core.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
