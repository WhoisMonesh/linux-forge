```bash
grep -n 'LEGACY_DRIFT_CI269' /opt/gitops/trivy/frost.yaml
sed -i 's|LEGACY_DRIFT_CI269|scan target: frost|g' /opt/gitops/trivy/frost.yaml
cat /opt/gitops/trivy/frost.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/frost.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI269`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
