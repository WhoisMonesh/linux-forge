```bash
grep -n 'LEGACY_DRIFT_CI261' /opt/gitops/trivy/drift.yaml
sed -i 's|LEGACY_DRIFT_CI261|scan target: drift|g' /opt/gitops/trivy/drift.yaml
cat /opt/gitops/trivy/drift.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/drift.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI261`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
