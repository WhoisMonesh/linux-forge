```bash
grep -n 'LEGACY_DRIFT_CI229' /opt/gitops/flux/mesh.yaml
sed -i 's|LEGACY_DRIFT_CI229|name: mesh|g' /opt/gitops/flux/mesh.yaml
cat /opt/gitops/flux/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
