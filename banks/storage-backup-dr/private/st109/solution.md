```bash
grep -n 'LEGACY_DRIFT_ST109' /etc/mdadm/conf.d/ha.conf
sed -i 's|LEGACY_DRIFT_ST109|/dev/md/ha|g' /etc/mdadm/conf.d/ha.conf
cat /etc/mdadm/conf.d/ha.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/ha.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST109`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
