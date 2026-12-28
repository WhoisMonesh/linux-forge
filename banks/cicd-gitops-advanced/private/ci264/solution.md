```bash
grep -n 'LEGACY_DRIFT_CI264' /opt/gitops/trivy/ember.yaml
sed -i 's|LEGACY_DRIFT_CI264|scan target: ember|g' /opt/gitops/trivy/ember.yaml
cat /opt/gitops/trivy/ember.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/ember.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI264`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
