```bash
grep -n 'LEGACY_DRIFT_ST123' /etc/mdadm/conf.d/mesh.conf
sed -i 's|LEGACY_DRIFT_ST123|/dev/md/mesh|g' /etc/mdadm/conf.d/mesh.conf
cat /etc/mdadm/conf.d/mesh.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/mesh.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST123`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
