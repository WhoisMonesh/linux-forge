```bash
grep -n 'LEGACY_DRIFT_CI279' /opt/gitops/trivy/kernel.yaml
sed -i 's|LEGACY_DRIFT_CI279|scan target: kernel|g' /opt/gitops/trivy/kernel.yaml
cat /opt/gitops/trivy/kernel.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/kernel.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI279`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
