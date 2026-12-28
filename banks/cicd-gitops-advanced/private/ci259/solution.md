```bash
grep -n 'LEGACY_DRIFT_CI259' /opt/gitops/trivy/core.yaml
sed -i 's|LEGACY_DRIFT_CI259|scan target: core|g' /opt/gitops/trivy/core.yaml
cat /opt/gitops/trivy/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/core.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI259`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
