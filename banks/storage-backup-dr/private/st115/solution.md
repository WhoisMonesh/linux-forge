```bash
grep -n 'LEGACY_DRIFT_ST115' /etc/mdadm/conf.d/ing.conf
sed -i 's|LEGACY_DRIFT_ST115|/dev/md/ing|g' /etc/mdadm/conf.d/ing.conf
cat /etc/mdadm/conf.d/ing.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/ing.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST115`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
