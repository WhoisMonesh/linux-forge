```bash
grep -n 'LEGACY_DRIFT_CI275' /opt/gitops/trivy/horizon.yaml
sed -i 's|LEGACY_DRIFT_CI275|scan target: horizon|g' /opt/gitops/trivy/horizon.yaml
cat /opt/gitops/trivy/horizon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/horizon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
