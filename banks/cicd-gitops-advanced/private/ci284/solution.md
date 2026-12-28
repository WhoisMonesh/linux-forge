```bash
grep -n 'LEGACY_DRIFT_CI284' /opt/gitops/trivy/lens.yaml
sed -i 's|LEGACY_DRIFT_CI284|scan target: lens|g' /opt/gitops/trivy/lens.yaml
cat /opt/gitops/trivy/lens.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/lens.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
