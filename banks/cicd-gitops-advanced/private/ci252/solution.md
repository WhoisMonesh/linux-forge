```bash
grep -n 'LEGACY_DRIFT_CI252' /opt/gitops/trivy/bridge.yaml
sed -i 's|LEGACY_DRIFT_CI252|scan target: bridge|g' /opt/gitops/trivy/bridge.yaml
cat /opt/gitops/trivy/bridge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/bridge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
