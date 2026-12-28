```bash
grep -n 'LEGACY_DRIFT_CI256' /opt/gitops/trivy/cloud.yaml
sed -i 's|LEGACY_DRIFT_CI256|scan target: cloud|g' /opt/gitops/trivy/cloud.yaml
cat /opt/gitops/trivy/cloud.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/cloud.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI256`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
