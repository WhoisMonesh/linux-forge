```bash
grep -n 'LEGACY_DRIFT_CI265' /opt/gitops/trivy/falcon.yaml
sed -i 's|LEGACY_DRIFT_CI265|scan target: falcon|g' /opt/gitops/trivy/falcon.yaml
cat /opt/gitops/trivy/falcon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/falcon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI265`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
