```bash
grep -n 'LEGACY_DRIFT_ST071' /etc/mdadm/conf.d/bak.conf
sed -i 's|LEGACY_DRIFT_ST071|/dev/md/bak|g' /etc/mdadm/conf.d/bak.conf
cat /etc/mdadm/conf.d/bak.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/bak.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
