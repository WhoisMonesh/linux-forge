```bash
grep -n 'LEGACY_DRIFT_ST083' /etc/mdadm/conf.d/ci.conf
sed -i 's|LEGACY_DRIFT_ST083|/dev/md/ci|g' /etc/mdadm/conf.d/ci.conf
cat /etc/mdadm/conf.d/ci.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/ci.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
