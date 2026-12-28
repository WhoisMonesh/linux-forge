```bash
grep -n 'LEGACY_DRIFT_CI213' /opt/gitops/flux/harbor.yaml
sed -i 's|LEGACY_DRIFT_CI213|name: harbor|g' /opt/gitops/flux/harbor.yaml
cat /opt/gitops/flux/harbor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/harbor.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
