```bash
grep -n 'LEGACY_DRIFT_CI281' /opt/gitops/trivy/lantern.yaml
sed -i 's|LEGACY_DRIFT_CI281|scan target: lantern|g' /opt/gitops/trivy/lantern.yaml
cat /opt/gitops/trivy/lantern.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/lantern.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI281`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
