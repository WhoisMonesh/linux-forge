```bash
grep -n 'LEGACY_DRIFT_CI294' /opt/gitops/trivy/nova.yaml
sed -i 's|LEGACY_DRIFT_CI294|scan target: nova|g' /opt/gitops/trivy/nova.yaml
cat /opt/gitops/trivy/nova.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/nova.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI294`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
