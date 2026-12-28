```bash
grep -n 'LEGACY_DRIFT_CI242' /opt/gitops/trivy/beta.yaml
sed -i 's|LEGACY_DRIFT_CI242|scan target: beta|g' /opt/gitops/trivy/beta.yaml
cat /opt/gitops/trivy/beta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/beta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
