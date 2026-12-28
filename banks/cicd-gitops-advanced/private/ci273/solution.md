```bash
grep -n 'LEGACY_DRIFT_CI273' /opt/gitops/trivy/harbor.yaml
sed -i 's|LEGACY_DRIFT_CI273|scan target: harbor|g' /opt/gitops/trivy/harbor.yaml
cat /opt/gitops/trivy/harbor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/harbor.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
