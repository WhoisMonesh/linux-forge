```bash
grep -n 'LEGACY_DRIFT_CI289' /opt/gitops/trivy/mesh.yaml
sed -i 's|LEGACY_DRIFT_CI289|scan target: mesh|g' /opt/gitops/trivy/mesh.yaml
cat /opt/gitops/trivy/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI289`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
