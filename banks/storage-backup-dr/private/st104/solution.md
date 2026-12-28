```bash
grep -n 'LEGACY_DRIFT_ST104' /etc/mdadm/conf.d/geo.conf
sed -i 's|LEGACY_DRIFT_ST104|/dev/md/geo|g' /etc/mdadm/conf.d/geo.conf
cat /etc/mdadm/conf.d/geo.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/geo.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
