```bash
grep -n 'LEGACY_DRIFT_ST124' /etc/mdadm/conf.d/meta.conf
sed -i 's|LEGACY_DRIFT_ST124|/dev/md/meta|g' /etc/mdadm/conf.d/meta.conf
cat /etc/mdadm/conf.d/meta.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/meta.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST124`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
