```bash
grep -n 'LEGACY_DRIFT_CI283' /opt/gitops/trivy/legacy.yaml
sed -i 's|LEGACY_DRIFT_CI283|scan target: legacy|g' /opt/gitops/trivy/legacy.yaml
cat /opt/gitops/trivy/legacy.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/legacy.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI283`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
