```bash
grep -n 'LEGACY_DRIFT_SR061' /opt/chaos/pod/mesh.yaml
sed -i 's|LEGACY_DRIFT_SR061|name: kill-mesh|g' /opt/chaos/pod/mesh.yaml
cat /opt/chaos/pod/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR061`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
