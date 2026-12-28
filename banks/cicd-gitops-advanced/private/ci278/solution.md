```bash
grep -n 'LEGACY_DRIFT_CI278' /opt/gitops/trivy/jet.yaml
sed -i 's|LEGACY_DRIFT_CI278|scan target: jet|g' /opt/gitops/trivy/jet.yaml
cat /opt/gitops/trivy/jet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/jet.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI278`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
