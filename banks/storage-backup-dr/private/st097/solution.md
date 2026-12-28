```bash
grep -n 'LEGACY_DRIFT_ST097' /etc/mdadm/conf.d/fed.conf
sed -i 's|LEGACY_DRIFT_ST097|/dev/md/fed|g' /etc/mdadm/conf.d/fed.conf
cat /etc/mdadm/conf.d/fed.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/fed.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
