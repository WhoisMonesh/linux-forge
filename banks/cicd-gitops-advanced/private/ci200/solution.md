```bash
grep -n 'LEGACY_DRIFT_CI200' /opt/gitops/flux/crown.yaml
sed -i 's|LEGACY_DRIFT_CI200|name: crown|g' /opt/gitops/flux/crown.yaml
cat /opt/gitops/flux/crown.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/crown.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
