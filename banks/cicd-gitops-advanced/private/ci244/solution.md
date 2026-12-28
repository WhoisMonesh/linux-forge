```bash
grep -n 'LEGACY_DRIFT_CI244' /opt/gitops/trivy/delta.yaml
sed -i 's|LEGACY_DRIFT_CI244|scan target: delta|g' /opt/gitops/trivy/delta.yaml
cat /opt/gitops/trivy/delta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/delta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
