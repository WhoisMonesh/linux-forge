```bash
grep -n 'LEGACY_DRIFT_CI299' /opt/gitops/trivy/oxide.yaml
sed -i 's|LEGACY_DRIFT_CI299|scan target: oxide|g' /opt/gitops/trivy/oxide.yaml
cat /opt/gitops/trivy/oxide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/oxide.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
