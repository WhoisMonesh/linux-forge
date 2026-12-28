```bash
grep -n 'LEGACY_DRIFT_CI270' /opt/gitops/trivy/fusion.yaml
sed -i 's|LEGACY_DRIFT_CI270|scan target: fusion|g' /opt/gitops/trivy/fusion.yaml
cat /opt/gitops/trivy/fusion.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/fusion.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI270`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
