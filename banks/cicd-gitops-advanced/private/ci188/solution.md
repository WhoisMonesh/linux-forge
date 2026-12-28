```bash
grep -n 'LEGACY_DRIFT_CI188' /opt/gitops/flux/omega.yaml
sed -i 's|LEGACY_DRIFT_CI188|name: omega|g' /opt/gitops/flux/omega.yaml
cat /opt/gitops/flux/omega.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/omega.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI188`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
