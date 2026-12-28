```bash
grep -n 'LEGACY_DRIFT_CI218' /opt/gitops/flux/jet.yaml
sed -i 's|LEGACY_DRIFT_CI218|name: jet|g' /opt/gitops/flux/jet.yaml
cat /opt/gitops/flux/jet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/jet.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
