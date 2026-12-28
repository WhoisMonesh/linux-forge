```bash
grep -n 'LEGACY_DRIFT_CI300' /opt/gitops/trivy/peak.yaml
sed -i 's|LEGACY_DRIFT_CI300|scan target: peak|g' /opt/gitops/trivy/peak.yaml
cat /opt/gitops/trivy/peak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/peak.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI300`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
