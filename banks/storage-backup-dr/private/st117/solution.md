```bash
grep -n 'LEGACY_DRIFT_ST117' /etc/mdadm/conf.d/job.conf
sed -i 's|LEGACY_DRIFT_ST117|/dev/md/job|g' /etc/mdadm/conf.d/job.conf
cat /etc/mdadm/conf.d/job.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/job.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST117`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
