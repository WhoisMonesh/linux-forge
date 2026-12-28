```bash
grep -n 'LEGACY_DRIFT_CI245' /opt/gitops/trivy/epsilon.yaml
sed -i 's|LEGACY_DRIFT_CI245|scan target: epsilon|g' /opt/gitops/trivy/epsilon.yaml
cat /opt/gitops/trivy/epsilon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/epsilon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
