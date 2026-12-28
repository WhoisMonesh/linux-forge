```bash
grep -n 'LEGACY_DRIFT_CI295' /opt/gitops/trivy/oasis.yaml
sed -i 's|LEGACY_DRIFT_CI295|scan target: oasis|g' /opt/gitops/trivy/oasis.yaml
cat /opt/gitops/trivy/oasis.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/oasis.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI295`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
