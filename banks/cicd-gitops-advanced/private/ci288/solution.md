```bash
grep -n 'LEGACY_DRIFT_CI288' /opt/gitops/trivy/mercury.yaml
sed -i 's|LEGACY_DRIFT_CI288|scan target: mercury|g' /opt/gitops/trivy/mercury.yaml
cat /opt/gitops/trivy/mercury.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/mercury.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
