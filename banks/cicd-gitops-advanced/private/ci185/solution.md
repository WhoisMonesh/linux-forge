```bash
grep -n 'LEGACY_DRIFT_CI185' /opt/gitops/flux/epsilon.yaml
sed -i 's|LEGACY_DRIFT_CI185|name: epsilon|g' /opt/gitops/flux/epsilon.yaml
cat /opt/gitops/flux/epsilon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/epsilon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
