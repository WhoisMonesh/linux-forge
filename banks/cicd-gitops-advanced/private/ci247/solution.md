```bash
grep -n 'LEGACY_DRIFT_CI247' /opt/gitops/trivy/theta.yaml
sed -i 's|LEGACY_DRIFT_CI247|scan target: theta|g' /opt/gitops/trivy/theta.yaml
cat /opt/gitops/trivy/theta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/theta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
