```bash
grep -n 'LEGACY_DRIFT_CI274' /opt/gitops/trivy/helix.yaml
sed -i 's|LEGACY_DRIFT_CI274|scan target: helix|g' /opt/gitops/trivy/helix.yaml
cat /opt/gitops/trivy/helix.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/helix.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
