```bash
grep -n 'LEGACY_DRIFT_CI255' /opt/gitops/trivy/cipher.yaml
sed -i 's|LEGACY_DRIFT_CI255|scan target: cipher|g' /opt/gitops/trivy/cipher.yaml
cat /opt/gitops/trivy/cipher.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/cipher.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI255`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
