```bash
grep -n 'LEGACY_DRIFT_CI237' /opt/gitops/flux/orbit.yaml
sed -i 's|LEGACY_DRIFT_CI237|name: orbit|g' /opt/gitops/flux/orbit.yaml
cat /opt/gitops/flux/orbit.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/orbit.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI237`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
