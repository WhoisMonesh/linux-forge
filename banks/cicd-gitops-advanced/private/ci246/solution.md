```bash
grep -n 'LEGACY_DRIFT_CI246' /opt/gitops/trivy/zeta.yaml
sed -i 's|LEGACY_DRIFT_CI246|scan target: zeta|g' /opt/gitops/trivy/zeta.yaml
cat /opt/gitops/trivy/zeta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/zeta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI246`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
