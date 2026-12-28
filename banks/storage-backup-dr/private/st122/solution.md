```bash
grep -n 'LEGACY_DRIFT_ST122' /etc/mdadm/conf.d/map.conf
sed -i 's|LEGACY_DRIFT_ST122|/dev/md/map|g' /etc/mdadm/conf.d/map.conf
cat /etc/mdadm/conf.d/map.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/map.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST122`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
