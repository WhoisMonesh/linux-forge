```bash
grep -n 'LEGACY_DRIFT_CI260' /opt/gitops/trivy/crown.yaml
sed -i 's|LEGACY_DRIFT_CI260|scan target: crown|g' /opt/gitops/trivy/crown.yaml
cat /opt/gitops/trivy/crown.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/crown.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI260`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
