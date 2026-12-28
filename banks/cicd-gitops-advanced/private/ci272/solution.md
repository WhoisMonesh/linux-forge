```bash
grep -n 'LEGACY_DRIFT_CI272' /opt/gitops/trivy/granite.yaml
sed -i 's|LEGACY_DRIFT_CI272|scan target: granite|g' /opt/gitops/trivy/granite.yaml
cat /opt/gitops/trivy/granite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/granite.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI272`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
