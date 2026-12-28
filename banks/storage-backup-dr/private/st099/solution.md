```bash
grep -n 'LEGACY_DRIFT_ST099' /etc/mdadm/conf.d/fin.conf
sed -i 's|LEGACY_DRIFT_ST099|/dev/md/fin|g' /etc/mdadm/conf.d/fin.conf
cat /etc/mdadm/conf.d/fin.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/fin.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
