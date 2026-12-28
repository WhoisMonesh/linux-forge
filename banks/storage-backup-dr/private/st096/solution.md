```bash
grep -n 'LEGACY_DRIFT_ST096' /etc/mdadm/conf.d/exp.conf
sed -i 's|LEGACY_DRIFT_ST096|/dev/md/exp|g' /etc/mdadm/conf.d/exp.conf
cat /etc/mdadm/conf.d/exp.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/exp.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST096`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
