```bash
grep -n 'LEGACY_DRIFT_ST080' /etc/mdadm/conf.d/cdn.conf
sed -i 's|LEGACY_DRIFT_ST080|/dev/md/cdn|g' /etc/mdadm/conf.d/cdn.conf
cat /etc/mdadm/conf.d/cdn.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/cdn.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
