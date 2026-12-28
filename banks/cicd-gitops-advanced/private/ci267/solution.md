```bash
grep -n 'LEGACY_DRIFT_CI267' /opt/gitops/trivy/flare.yaml
sed -i 's|LEGACY_DRIFT_CI267|scan target: flare|g' /opt/gitops/trivy/flare.yaml
cat /opt/gitops/trivy/flare.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/flare.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
