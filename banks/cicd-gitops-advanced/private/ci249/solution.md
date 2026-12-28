```bash
grep -n 'LEGACY_DRIFT_CI249' /opt/gitops/trivy/apex.yaml
sed -i 's|LEGACY_DRIFT_CI249|scan target: apex|g' /opt/gitops/trivy/apex.yaml
cat /opt/gitops/trivy/apex.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/apex.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
