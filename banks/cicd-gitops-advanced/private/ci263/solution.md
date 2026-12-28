```bash
grep -n 'LEGACY_DRIFT_CI263' /opt/gitops/trivy/edge.yaml
sed -i 's|LEGACY_DRIFT_CI263|scan target: edge|g' /opt/gitops/trivy/edge.yaml
cat /opt/gitops/trivy/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI263`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
