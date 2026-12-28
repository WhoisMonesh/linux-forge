```bash
grep -n 'LEGACY_DRIFT_CI285' /opt/gitops/trivy/lunar.yaml
sed -i 's|LEGACY_DRIFT_CI285|scan target: lunar|g' /opt/gitops/trivy/lunar.yaml
cat /opt/gitops/trivy/lunar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/lunar.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI285`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
