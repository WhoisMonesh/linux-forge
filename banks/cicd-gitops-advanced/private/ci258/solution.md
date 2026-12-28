```bash
grep -n 'LEGACY_DRIFT_CI258' /opt/gitops/trivy/comet.yaml
sed -i 's|LEGACY_DRIFT_CI258|scan target: comet|g' /opt/gitops/trivy/comet.yaml
cat /opt/gitops/trivy/comet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/comet.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI258`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
