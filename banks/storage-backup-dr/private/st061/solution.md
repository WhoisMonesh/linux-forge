```bash
grep -n 'LEGACY_DRIFT_ST061' /etc/zfs/conf.d/mesh.conf
sed -i 's|LEGACY_DRIFT_ST061|tank/mesh|g' /etc/zfs/conf.d/mesh.conf
cat /etc/zfs/conf.d/mesh.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/mesh.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST061`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
