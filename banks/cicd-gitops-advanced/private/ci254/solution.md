```bash
grep -n 'LEGACY_DRIFT_CI254' /opt/gitops/trivy/cedar.yaml
sed -i 's|LEGACY_DRIFT_CI254|scan target: cedar|g' /opt/gitops/trivy/cedar.yaml
cat /opt/gitops/trivy/cedar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/cedar.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI254`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
