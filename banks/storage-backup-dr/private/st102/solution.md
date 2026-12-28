```bash
grep -n 'LEGACY_DRIFT_ST102' /etc/mdadm/conf.d/form.conf
sed -i 's|LEGACY_DRIFT_ST102|/dev/md/form|g' /etc/mdadm/conf.d/form.conf
cat /etc/mdadm/conf.d/form.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/form.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
