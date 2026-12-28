```bash
grep -n 'LEGACY_DRIFT_CI277' /opt/gitops/trivy/jade.yaml
sed -i 's|LEGACY_DRIFT_CI277|scan target: jade|g' /opt/gitops/trivy/jade.yaml
cat /opt/gitops/trivy/jade.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/jade.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
