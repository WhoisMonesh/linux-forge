```bash
grep -n 'LEGACY_DRIFT_ST074' /etc/mdadm/conf.d/blob.conf
sed -i 's|LEGACY_DRIFT_ST074|/dev/md/blob|g' /etc/mdadm/conf.d/blob.conf
cat /etc/mdadm/conf.d/blob.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/blob.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
