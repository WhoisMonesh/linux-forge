```bash
grep -n 'LEGACY_DRIFT_ST100' /etc/mdadm/conf.d/flag.conf
sed -i 's|LEGACY_DRIFT_ST100|/dev/md/flag|g' /etc/mdadm/conf.d/flag.conf
cat /etc/mdadm/conf.d/flag.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/flag.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
