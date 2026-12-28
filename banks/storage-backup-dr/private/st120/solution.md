```bash
grep -n 'LEGACY_DRIFT_ST120' /etc/mdadm/conf.d/log.conf
sed -i 's|LEGACY_DRIFT_ST120|/dev/md/log|g' /etc/mdadm/conf.d/log.conf
cat /etc/mdadm/conf.d/log.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/log.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST120`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
