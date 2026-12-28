```bash
grep -n 'LEGACY_DRIFT_ST065' /etc/mdadm/conf.d/alert.conf
sed -i 's|LEGACY_DRIFT_ST065|/dev/md/alert|g' /etc/mdadm/conf.d/alert.conf
cat /etc/mdadm/conf.d/alert.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/alert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
