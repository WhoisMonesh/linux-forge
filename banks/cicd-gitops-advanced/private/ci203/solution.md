```bash
grep -n 'LEGACY_DRIFT_CI203' /opt/gitops/flux/edge.yaml
sed -i 's|LEGACY_DRIFT_CI203|name: edge|g' /opt/gitops/flux/edge.yaml
cat /opt/gitops/flux/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
