```bash
grep -n 'LEGACY_DRIFT_ST066' /etc/mdadm/conf.d/api.conf
sed -i 's|LEGACY_DRIFT_ST066|/dev/md/api|g' /etc/mdadm/conf.d/api.conf
cat /etc/mdadm/conf.d/api.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/api.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
