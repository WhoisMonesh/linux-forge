```bash
grep -n 'LEGACY_DRIFT_CI253' /opt/gitops/trivy/carbon.yaml
sed -i 's|LEGACY_DRIFT_CI253|scan target: carbon|g' /opt/gitops/trivy/carbon.yaml
cat /opt/gitops/trivy/carbon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/carbon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
