```bash
grep -n 'LEGACY_DRIFT_ST077' /etc/mdadm/conf.d/cache.conf
sed -i 's|LEGACY_DRIFT_ST077|/dev/md/cache|g' /etc/mdadm/conf.d/cache.conf
cat /etc/mdadm/conf.d/cache.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/cache.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
