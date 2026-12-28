```bash
grep -n 'LEGACY_DRIFT_CI296' /opt/gitops/trivy/onyx.yaml
sed -i 's|LEGACY_DRIFT_CI296|scan target: onyx|g' /opt/gitops/trivy/onyx.yaml
cat /opt/gitops/trivy/onyx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/onyx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI296`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
