```bash
grep -n 'LEGACY_DRIFT_CI292' /opt/gitops/trivy/nimbus.yaml
sed -i 's|LEGACY_DRIFT_CI292|scan target: nimbus|g' /opt/gitops/trivy/nimbus.yaml
cat /opt/gitops/trivy/nimbus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/nimbus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI292`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
