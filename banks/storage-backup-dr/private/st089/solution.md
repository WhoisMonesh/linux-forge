```bash
grep -n 'LEGACY_DRIFT_ST089' /etc/mdadm/conf.d/data.conf
sed -i 's|LEGACY_DRIFT_ST089|/dev/md/data|g' /etc/mdadm/conf.d/data.conf
cat /etc/mdadm/conf.d/data.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/data.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
