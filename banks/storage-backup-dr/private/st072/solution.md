```bash
grep -n 'LEGACY_DRIFT_ST072' /etc/mdadm/conf.d/batch.conf
sed -i 's|LEGACY_DRIFT_ST072|/dev/md/batch|g' /etc/mdadm/conf.d/batch.conf
cat /etc/mdadm/conf.d/batch.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/batch.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
