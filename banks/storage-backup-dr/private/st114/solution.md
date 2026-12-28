```bash
grep -n 'LEGACY_DRIFT_ST114' /etc/mdadm/conf.d/img.conf
sed -i 's|LEGACY_DRIFT_ST114|/dev/md/img|g' /etc/mdadm/conf.d/img.conf
cat /etc/mdadm/conf.d/img.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/img.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST114`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
