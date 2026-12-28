```bash
grep -n 'LEGACY_DRIFT_CI248' /opt/gitops/trivy/omega.yaml
sed -i 's|LEGACY_DRIFT_CI248|scan target: omega|g' /opt/gitops/trivy/omega.yaml
cat /opt/gitops/trivy/omega.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/omega.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
