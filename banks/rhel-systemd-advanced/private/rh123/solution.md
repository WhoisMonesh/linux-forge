```bash
grep -n 'LEGACY_DRIFT_RH123' /etc/systemd/system/watch-mesh.path
sed -i 's|LEGACY_DRIFT_RH123|PathChanged=/opt/watch/mesh|g' /etc/systemd/system/watch-mesh.path
cat /etc/systemd/system/watch-mesh.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-mesh.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH123`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
