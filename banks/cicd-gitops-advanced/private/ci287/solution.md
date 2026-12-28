```bash
grep -n 'LEGACY_DRIFT_CI287' /opt/gitops/trivy/meadow.yaml
sed -i 's|LEGACY_DRIFT_CI287|scan target: meadow|g' /opt/gitops/trivy/meadow.yaml
cat /opt/gitops/trivy/meadow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/meadow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
