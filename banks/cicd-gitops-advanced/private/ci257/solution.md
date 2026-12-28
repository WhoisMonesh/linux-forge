```bash
grep -n 'LEGACY_DRIFT_CI257' /opt/gitops/trivy/cobalt.yaml
sed -i 's|LEGACY_DRIFT_CI257|scan target: cobalt|g' /opt/gitops/trivy/cobalt.yaml
cat /opt/gitops/trivy/cobalt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/cobalt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI257`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
